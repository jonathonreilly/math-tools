"""Rebuild the six-site pencil using permutation modules. All tests are exact."""
from itertools import product, permutations
from math import comb
from fractions import Fraction
from collections import defaultdict

def quotient(a, b):
    q, r = divmod(a, b)
    assert not r
    return q

def characters(p):
    # Count invariant subsets of sizes one, two and three from cycle lengths.
    rem = set(range(6))
    cycles = []
    while rem:
        i = next(iter(rem))
        n = 0
        while i in rem:
            rem.remove(i)
            i = p[i]
            n += 1
        cycles.append(n)
    f, t, h = (cycles.count(n) for n in (1,2,3))
    sign = (-1)**(6-len(cycles))
    a = f-1
    pairs = comb(f,2)+t
    two = pairs - f
    three = comb(f,3)+f*t+h - pairs
    wedge = quotient(a*a - (f + 2*t - 1), 2)
    # Regular character, after removing these five and their sign twists.
    rem = (720 if f == 6 else 0) - (1+sign)*(1+5*a+9*two+10*wedge+5*three)
    return 1, a, two, wedge, three, quotient(rem,16), three*sign

def coefficient(c):
    # Weyl dimensions of the seven U(3) modules in the order of Thm 14.
    shapes = [(6,0,0),(5,1,0),(4,2,0),(4,1,1),(3,3,0),(3,2,1),(2,2,2)]
    dims = [quotient((i-j+1)*(i-k+2)*(j-k+1),2) for i,j,k in shapes]
    weights = (2,15,27,20,10,64,7)
    a = sum(Fraction(w*r,d) for w,r,d in zip(weights,c,dims))*20*504/720
    b = Fraction(400*18*c[3],720*dims[3])
    assert a.denominator == b.denominator == 1
    return int(a), int(b)

words = list(product(range(3),repeat=6))
idx = dict(zip(words,range(len(words))))
entries = defaultdict(lambda: [0,0])
table = {}
orth = [[0]*7 for _ in range(7)]
for p in permutations(range(6)):
    c = characters(p)
    for i in range(7):
        for j in range(7):
            orth[i][j] += c[i]*c[j]
    if c not in table:
        table[c] = coefficient(c)
    a,b = table[c]
    for i,w in enumerate(words):
        j = idx[tuple(w[x] for x in p)]
        r = entries[i,j]
        r[0] += a
        r[1] += b
assert all(orth[i][j] == 720*(i==j) for i in range(7) for j in range(7))
assert sum(a for (i,j),(a,b) in entries.items() if i==j)==504*2900
assert sum(b for (i,j),(a,b) in entries.items() if i==j)==18*400
assert sum(b*b for a,b in entries.values()) == (18*40)**2
print('Character orthogonality, traces 2900 and 400, Frobenius norm 40 verified')

def mm(a,b):
    cols = list(zip(*b))
    rows = [[(i,x) for i,x in enumerate(row) if x] for row in a]
    return [[sum(x * y[i] for i,x in row) for y in cols] for row in rows]

def add(m,n,x=1,y=1):
    return [[x*a+y*b for a,b in zip(s,t)] for s,t in zip(m,n)]

def scale(m,x):
    return [[x*a for a in row] for row in m]

def trace(a):
    return sum(row[i] for i,row in enumerate(a))

def psd(a):
    # Fraction-free Schur reduction. A zero pivot must have a zero row.
    n = len(a)
    assert all(list(col)==row for col,row in zip(zip(*a),a))
    rank = 0
    denom = 1
    for i in range(n):
        r = a[i]
        d = r[i]
        assert d >= 0
        if d == 0:
            assert not any(r[i:])
            continue
        rank += 1
        for j in range(i+1,n):
            t = a[j]
            for h in range(j,n):
                t[h] = quotient(d*t[h] - r[j]*r[h],denom)
        denom = d
    return rank

for k in (1,2,3):
    groups = defaultdict(list)
    for i,w in enumerate(words):
        groups[tuple(w[:k].count(x)-w[k:].count(x) for x in range(3))].append(i)
    base = 3**(6-k)
    def get(i,j):
        return entries.get((j//base*base+i%base,i//base*base+j%base),(0,0))
    rank = tr = tm = tn = nz = 0
    for ix in groups.values():
        m = [[get(i,j)[0] for j in ix] for i in ix]
        nz += sum(x!=0 for row in m for x in row)
        if k<3:
            rank += psd(m)
            continue
        n = [[get(i,j)[1] - 18*(i==j) for j in ix] for i in ix]
        assert n == [list(r) for r in zip(*n)]
        mn,nm = mm(m,n),mm(n,m)
        c = add(mn,nm,1,-1)
        p = mm(list(zip(*c)),c)
        D = 20*(504*18)**2
        assert mm(p,p)==scale(p,D)
        pm,pn = mm(p,m),mm(p,n)
        assert pm==mm(m,p) and pn==mm(n,p)
        assert mm(pm,m)==scale(p,504**2)
        assert mm(pn,n)==scale(p,6*18**2)
        assert mm(p,add(mn,nm))==scale(p,2*504*18)
        tr += trace(p)
        tm += trace(pm)
        tn += trace(pn)
        rank += psd(add(m,p,D,504))
    assert nz == sum(a!=0 for a,b in entries.values())
    if k==3:
        assert tr == 64*D and tm==tn==0
        assert all(get(i,j)[1]==0 for i in range(729) for j in range(729)
                   if any(words[i][:3].count(x)-words[i][3:].count(x) !=
                          words[j][:3].count(x)-words[j][3:].count(x) for x in range(3)))
        print('Commutator identities, rank 64 and both restricted traces verified')
    print('cut',k,'blocks',len(groups),'max size',max(map(len,groups.values())),'PSD rank',rank)
    assert rank == (681,621,656)[k-1]
