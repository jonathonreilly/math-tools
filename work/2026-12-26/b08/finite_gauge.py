"""Exact two-dimensional comparison for a three-edge cycle. Run with python3 -I."""
from fractions import Fraction
from itertools import product
from math import prod
from resource import getrusage, RUSAGE_SELF
import sys

# 0,1,2,3 represent 1,i,j,k. Bit 2 records a minus sign.
def mul(a,b):
    i,j = a%4,b%4
    neg = i*j != 0 and (i == j or (i-j)%3 == 1)
    return a ^ b ^ (4 if neg else 0)

def inv(a):
    return a^4 if a%4 else a

def dot(a,b):
    return int(a == b)-int(a == b^4)

def mm(a,b):
    cols = list(zip(*b))
    return [[sum(i*j for i,j in zip(r,c)) for c in cols] for r in a]

def square_pair(a):
    ids = list(product(range(len(a)),repeat=2))
    return [[a[i][j]*a[k][l] for j,l in ids] for i,k in ids]

def trace(a):
    return sum(r[i] for i,r in enumerate(a))

def power(a,k):
    assert k >= 1
    p = a
    for _ in range(k-1):
        p = mm(p,a)
    return p

# Use a power of two as the polynomial variable for exact nonnegative
# coefficient convolution. Three paired edges have total coefficient sum
# at most 8^12 * (2^16)^3 = 2^84, including class aggregation.
SHIFT = 96
BASE = 1 << SHIFT
def unpack(p):
    assert 0 <= p < BASE**25
    return [(p >> (j*SHIFT)) & (BASE-1) for j in range(25)]

def center(G, cls, sizes, paired):
    """Sum straight or interpolated edge weights at fixed holonomy classes.
    Divide by input class sizes, so the output reference count is included."""
    r = 4 if paired else 2
    half = r//2
    idx = list(product(G, repeat=r-1))
    edges = {}
    for z in idx:
        if paired:
            a,b,c = z
            straight = dot(0,b)+dot(a,c)
            cross = dot(0,c)+dot(a,b)
            edges[z] = (8+4*straight) + SHIFT*(4+cross-straight)
        else:
            edges[z] = 4+4*dot(0,z[0])
    # Relative coordinates for convolution under the common group action.
    table = {x:{y:mul(inv(x),y) for y in G} for x in G}
    val = {x:1<<edges[x] for x in idx}
    for _ in range(2):
        nxt = {}
        for x in idx:
            if paired:
                a,b,c = x
                total = sum(v << edges[table[i][a],table[j][b],table[k][c]]
                            for (i,j,k),v in val.items())
            else:
                total = sum(v << edges[table[i][x[0]],] for (i,),v in val.items())
            nxt[x] = len(G)*total
        val = nxt
    ids = list(product(range(len(sizes)), repeat=half))
    code = {u:i for i,u in enumerate(ids)}
    out = [[0]*len(ids) for _ in ids]
    for x in product(G,repeat=r):
        y = tuple(table[x[0]][u] for u in x[1:])
        z = tuple(cls[u] for u in x)
        out[code[z[:half]]][code[z[half:]]] += val[y]
    for u,row in zip(ids,out):
        den = prod(sizes[i] for i in u)
        for j,entry in enumerate(row):
            if paired:
                raw = unpack(entry)
                assert sum(raw) <= 1<<84 and all(a%den == 0 for a in raw)
                row[j] = [a//den for a in raw]
            else:
                assert entry%den == 0
                row[j] = entry//den
    return out

def slope_bound(p,q):
    """Max coefficient ratio for |d bias / d log(x)|, rounded up."""
    num = [0]*49
    den = [0]*49
    total = [a+b for a,b in zip(p,q)]
    for i in range(25):
        for j in range(25):
            num[i+j] += 2*(i-j)*p[i]*q[j]
            den[i+j] += total[i]*total[j]
    assert all(v or n == 0 for n,v in zip(num,den))
    return max(((abs(n)<<50)+v-1)//v for n,v in zip(num,den) if v)

def val_at(p,x):
    return sum((x**j)*a for j,a in enumerate(p))

def run(G, spectrum):
    assert all(mul(a,inv(a))==0 for a in G)
    assert all(mul(mul(a,b),c) == mul(a,mul(b,c)) for a,b,c in product(G,repeat=3))
    groups = sorted(set(tuple(sorted({mul(mul(h,a),inv(h)) for h in G})) for a in G))
    cls = {u:i for i,g in enumerate(groups) for u in g}
    sizes = [len(g) for g in groups]
    n = len(groups)
    m = 9
    print("Group size",len(G),"class sizes",sizes,"D",2*m,flush=True)
    M = center(G,cls,sizes,False)
    J = center(G,cls,sizes,True)
    assert [[sum(p) for p in r] for r in J] == square_pair(M)
    assert all(sizes[i]*M[i][j]==sizes[j]*M[j][i] for i,j in product(range(n),repeat=2))
    F = power(M,m)
    Z = trace(mm(F,F))
    R = Fraction(trace(power(M,4*m)),Z*Z)
    # Independent class-character prediction. Eigenvalues have common scale.
    specR = Fraction(sum(x**(12*m) for x in spectrum),
                     sum(x**(6*m) for x in spectrum)**2)
    assert R == specR
    A = square_pair(power(M,4))
    coeff = [mm(mm(A,[[p[k] for p in row] for row in J]),A) for k in range(25)]
    Qsum = 0
    dsum = Fraction()
    bsum = Fraction()
    bound = 0
    maxs = 0
    for a,b,c,d in product(range(n),repeat=4):
        i,j,h = a*n+b,c*n+d,d*n+c
        p,q = ([layer[i][k] for layer in coeff] for k in (j,h))
        assert val_at(p,4) == val_at(q,4)
        u,v = sum(p),sum(q)
        assert u==F[a][c]*F[b][d] and v==F[a][d]*F[b][c]
        wt = u*F[c][a]*F[d][b]
        Qsum += wt
        dsum += Fraction((u-v)**2*wt,u*u+v*v)
        bsum += Fraction((u-v)**2*wt,(u+v)**2)
        s = slope_bound(p,q)
        maxs = max(s,maxs)
        bound += wt*s*s
    assert Qsum==Z*Z and dsum/Qsum == 1-R
    # log 4 < 7/5, since exp(7/10) > 1+7/10+49/200+343/6000 > 2.
    low = bsum/Qsum
    high = Fraction(49*bound,25*Qsum*(1<<100))
    assert low <= high
    def bracket(x):
        k = (x.numerator*10**12)//x.denominator
        return f"[{k},{k+1}] x 10^-12"
    print("trace defect 1-R",bracket(1-R),"independent character and endpoint checks passed")
    print("length squared lower",bracket(low),"upper",bracket(high))
    print("sup score derivative majorant",bracket(Fraction(maxs,1<<50)))
    print("passes via length upper",3002*high <= 1,
          "fails length via endpoint lower",3002*low>1,"fails 1-R budget",1501*(1-R)>1,flush=True)

def control():
    # C_2^3. Bit 2 remains the central sign, and the other bits give
    # labels for four orthogonal vectors in the diagonal representation.
    global mul,inv
    mul = lambda a,b: a^b
    inv = lambda a: a
    run(tuple(range(8)),(353,255,255,255,255,225,225,225))

if __name__=="__main__" and sys.argv[1:]==["--control"]:
    control()
    print("Control peak resident, native units",getrusage(RUSAGE_SELF).ru_maxrss,sys.platform)
elif __name__=="__main__":
    assert mul(1,2)==3 and mul(2,1)==7
    run(tuple(range(8)),(353,255,225,225,225))
    run((0,1,4,5),(289,255,255,225))
    mem = getrusage(RUSAGE_SELF).ru_maxrss
    print("Peak resident MiB, rounded up",(mem+(1<<20)-1)//(1<<20) if sys.platform=="darwin" else (mem+1023)//1024)
