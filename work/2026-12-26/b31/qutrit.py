"""Independent integer check of the pencil on all 3^6 words.
No external packages, tables, or code from the paper.
Run with python3 -I work/qutrit.py
"""
from itertools import permutations, product
from functools import lru_cache
from collections import defaultdict
from math import factorial, gcd

shapes = ((6,0,0),(5,1,0),(4,2,0),(4,1,1),(3,3,0),(3,2,1),(2,2,2))
delta = (2,1,0)
an = (90,108,140,252,252,630,1764)  # 63 times coefficients
bn = (0,0,0,252,0,0,0)
den = 63*factorial(6)

def cycles(p):
    todo = set(range(len(p)))
    sizes = []
    while todo:
        i = min(todo)
        size = 0
        while i in todo:
            todo.remove(i)
            size += 1
            i = p[i]
        sizes.append(size)
    return tuple(sorted(sizes))

@lru_cache(None)
def characters(sizes):
    # Extract the coefficient of lambda+delta in the product of
    # the Vandermonde alternant and the cycle power sums.
    poly = {k:(-1)**sum(x<y for i,x in enumerate(k) for y in k[i+1:])
            for k in permutations(delta)}
    for s in sizes:
        out = defaultdict(int)
        for k,v in poly.items():
            for i in range(3):
                key = tuple(q+s*(i==j) for j,q in enumerate(k))
                out[key] += v
        poly = out
    return [poly.get(tuple(x+y for x,y in zip(lam,delta)),0) for lam in shapes]

dim = characters((1,)*6)
assert dim == [1,5,9,10,5,16,5]
terms = []
for perm in permutations(range(6)):
    co = [f*c for f,c in zip(dim,characters(cycles(perm)))]
    terms.append((perm, sum(x*y for x,y in zip(an,co)),sum(x*y for x,y in zip(bn,co))))
words = list(product(range(3),repeat=6))
# Form both numerators before any partial transpose.
entries = {}
g = den
for v in words:
    col = defaultdict(lambda:[0,0])
    for perm,x,y in terms:
        pair = col[tuple(v[i] for i in perm)]
        pair[0] += x
        pair[1] += y
    for u,(a,b) in col.items():
        if a or b:
            entries[u,v] = (a,b)
            g = gcd(g,a,b)
L = den//g
assert all(entries[v,u]==z for (u,v),z in entries.items())
assert sum(entries[u,u][0] for u in words)==2900*den
assert sum(entries[u,u][1] for u in words)==400*den
print("dimension",len(words),"nonzero pairs",len(entries),"denominator",L,flush=True)

def zeros(n):
    return [[0]*n for _ in range(n)]

def ident(n):
    return [[int(j==i) for j in range(n)] for i in range(n)]

def lin(*terms):
    n = len(terms[0][1])
    out = zeros(n)
    for k,M in terms:
        for row,r in zip(out,M):
            for j,t in enumerate(r):
                row[j] += k*t
    return out

def mul(A,B):
    out = zeros(len(A))
    for a,c in zip(A,out):
        for s,b in zip(a,B):
            if s:
                for j,y in enumerate(b):
                    c[j] += s*y
    return out

def tr(A):
    return sum(a[i] for i,a in enumerate(A))

def symmetric(A):
    return all(v==A[j][i] for i,row in enumerate(A) for j,v in enumerate(row))

def psd(A):
    # Fraction-free symmetric elimination. A zero pivot must have
    # zero residual row. All divisions are checked for exactness.
    assert symmetric(A)
    n = len(A)
    prev = 1
    rank = 0
    for i,row in enumerate(A):
        pivot = row[i]
        if pivot==0:
            assert not any(row[i:])
            continue
        assert pivot>0
        rank += 1
        for j in range(i+1,n):
            r = A[j]
            for k in range(j,n):
                value,rem = divmod(pivot*r[k]-row[j]*row[k],prev)
                assert rem==0
                r[k] = value
        prev = pivot
    return rank

for cut in (1,2,3):
    groups = defaultdict(list)
    for u in words:
        groups[tuple(u[cut:].count(j)-u[:cut].count(j) for j in range(3))].append(u)
    loc = {u:(s,i) for s,vs in groups.items() for i,u in enumerate(vs)}
    blocks = {s:(zeros(len(vs)),zeros(len(vs))) for s,vs in groups.items()}
    for (u,v),(a,b) in entries.items():
        s,i = loc[v[:cut]+u[cut:]]
        t,j = loc[u[:cut]+v[cut:]]
        assert t==s and a%g==b%g==0
        M,B = blocks[s]
        M[i][j],B[i][j] = a//g,b//g
    totalrank = 0
    minranks = [0,0]
    for M,B in blocks.values():
        n = len(M)
        assert symmetric(M) and symmetric(B)
        I,O = ident(n),zeros(n)
        D = lin((1,B),(-1,M),(-L,I))
        MD,DM = mul(M,D),mul(D,M)
        C = lin((1,MD),(-1,DM))
        # For scaled M,D, the projection is -C^2/(20 L^4).
        scale = 20*L**4
        P = lin((-1,mul(C,C)))
        assert symmetric(P) and mul(P,C)==lin((scale,C))
        assert mul(M,P)==mul(P,M) and mul(B,P)==mul(P,B)
        assert mul(lin((1,mul(M,M)),(-L*L,I)),C)==O
        assert mul(lin((1,mul(D,D)),(-5*L*L,I)),C)==O
        assert mul(lin((1,MD),(1,DM)),C)==O
        assert tr(P)%scale==0
        totalrank += tr(P)//scale
        Q = lin((scale,I),(-1,P))
        # 300L*(M/L +/- B/(100L) + I/15) on the complement.
        for j,sign in enumerate((-1,1)):
            F = lin((300,M),(3*sign,B),(20*L,I))
            Y = lin((1,mul(F,Q)),(1,P))
            common = gcd(*(x for r in Y for x in r))
            if common>1:
                Y = [[x//common for x in r] for r in Y]
            minranks[j] += psd(Y)
    print("cut",cut,"blocks",len(blocks),"largest",max(map(len,groups.values())),
          "active rank",totalrank,"shifted endpoint ranks",*minranks,flush=True)
    assert (totalrank>0)==(cut==3)
print("CHECKED exact trace, symmetric blocks, commutator support, both quadratic identities, anticommutation, inactive endpoint PSD")
