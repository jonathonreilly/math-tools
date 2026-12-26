"""Small exact checks and numerical diagnostics. Run with python3 -I -B."""
import os
for key in ("VECLIB_MAXIMUM_THREADS", "OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS",
            "MKL_NUM_THREADS", "NUMEXPR_NUM_THREADS", "BLIS_NUM_THREADS"):
    os.environ[key] = "1"
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, product
from math import gcd, pi
import numpy as np


def neighbors():
    # Enumerate planes by their annihilators and lines by their generators.
    for q in (2, 3, 5):
        def norm(v):
            a = next((x for x in v if x), None)
            return tuple(x * pow(a, -1, q) % q for x in v) if a else v
        space = list(product(range(q), repeat=3))
        lines = {norm(v) for v in space} - {(0,0,0)}
        point = (1,0,0)
        counts = Counter()
        for u in lines:
            subspaces = [{tuple(k*x % q for x in u) for k in range(q)},
                         {v for v in space if sum(x*y for x,y in zip(u,v)) % q == 0}]
            for dim,S in enumerate(subspaces, 1):
                im = frozenset(v[1:] for v in S)
                counts[dim,point in S,im] += 1
        by_type = Counter((d,h,len(im),n) for (d,h,im),n in counts.items())
        assert by_type == Counter({(1,True,1,1):1, (1,False,q,q):q+1,
                                   (2,True,q,1):q+1, (2,False,q*q,q*q):1})
        print("CM | q",q,"projective lines",len(lines),"graphs and preimages",dict(by_type))


def parity():
    rows = list(product((-1,1),repeat=4))
    even = np.array([v for v in rows if np.prod(v)==1],dtype=int)
    odd = np.array([v for v in rows if np.prod(v)==-1],dtype=int)
    for M in (even,odd):
        assert np.array_equal(M.T @ M,8*np.eye(4,dtype=int))
    singles = Counter()
    for v,w in product(even,odd):
        where = np.flatnonzero(v==w)
        if len(where)==1:
            j = int(where[0])
            singles[j,int(v[j])] += 1
    assert len(singles)==8 and set(singles.values())=={4}
    print("Quadratic locus | both parity Gram matrices 8I | sole agreements",dict(singles))


def modrank(rows, p):
    pivots = {}
    for raw in rows:
        row = {k:v%p for k,v in raw.items() if v%p}
        while row:
            a = min(row)
            if a not in pivots:
                inv = pow(row[a],-1,p)
                pivots[a] = {k:v*inv%p for k,v in row.items()}
                break
            m = row[a]
            for k,v in pivots[a].items():
                r = (row.get(k,0)-m*v)%p
                if r:
                    row[k] = r
                else:
                    row.pop(k,None)
    return len(pivots)


def marks():
    # Three integral projective representatives. Test all indexed multisets.
    pts = ((0,1),(1,0),(1,1))
    equations = {}
    for ijk in product(range(3),repeat=3):
        rows = []
        for slot,j in product(range(3),range(2)):
            u,v,w = (pts[i] if k!=slot else pts[j] for k,i in enumerate(ijk))
            rows.append({4*a+2*b+c:u[a]*v[b]*w[c] for a,b,c in product(range(2),repeat=3)})
        equations[ijk] = rows
    n = 0
    for L in combinations_with_replacement(equations,4):
        if any(max(Counter(col).values())>2 for col in zip(*L)):
            continue
        assert modrank((r for x in L for r in equations[x]), 3)==8
        n += 1
    print("Weil | four-mark multisets with admissible fibers",n,"all rank 8 modulo 3")


def contraction():
    # Unnormalized character at orbit length n=4, exterior algebra on 6 or
    # 12 generators. Even letters U, odd letters W, encoded as bitsets.
    def toggle(poly, i, remove=False):
        mask = 1 << i
        return {(k^mask):v*(-1)**((k&(mask-1)).bit_count()) for k,v in poly.items()
                if bool(k&mask)==remove}
    def char(start):
        f = {0:1}
        for i,j in combinations(range(start,start+3),2):
            f[(3<<(2*i))|(3<<(2*j))] = -4
        f[63<<(2*start)] = 8
        return f
    def matrix(f,m,d):
        for word in combinations(range(m),d):
            row = f
            for i in word:
                row = toggle(row,i,bool(i%2))
            yield row
    f = char(0)
    ff = {k|l:v*w for k,v in f.items() for l,w in char(3).items()}
    for p in (101,103):
        ranks = [modrank(matrix(f,6,d),p) for d in (1,2)] + [modrank(matrix(ff,12,2),p)]
        assert ranks == [6,6,48]
        print("Weil | explicit contraction ranks with n=4 modulo",p,ranks)


def spheres():
    tested = mixed_failure = 0
    perms = ((0,1,2,3),(1,0,3,2),(2,3,0,1),(3,2,1,0))
    for n in range(2,13):
        units = [i for i in range(n) if gcd(i,n)==1]
        groups = defaultdict(list)
        for t in product(range(1,n),repeat=4):
            if sum(t)%n:
                continue
            key = tuple(min((i+j)%n, (-i-j)%n) for i,j in combinations(t,2))
            groups[key].append(t)
        for group in groups.values():
            for t,v in combinations_with_replacement(group,2):
                lifts = [(e,d) for perm,e,d in product(perms,(-1,1),(1,-1))
                         if (d==1 or n%2==0) and
                         tuple((e*t[j]+(n//2 if d<0 else 0))%n for j in perm)==v]
                assert lifts
                sums = [(sum((u*i)%n for i in t)//n-2,
                         sum((u*i)%n for i in v)//n-2) for u in units]
                if all((x==0)==(y==0) for x,y in sums):
                    assert all(y==e*d*x for x,y in sums for e,d in lifts)
                    tested += 1
                else:
                    mixed_failure += 1
    print("Covers | orders 2..12, matching mixedness",tested,"mismatches excluded",mixed_failure)


def signed():
    # Check Clifford sign vectors on every exterior basis element through rank 7.
    count = 0
    for r in range(1,8):
        nu = (1j,2,3j,4,5j,6,7j)[:r]
        for mask,i in product(range(1<<r),range(r)):
            neg = (-1)**((mask & ((1<<i)-1)).bit_count())
            goal = neg * (nu[i]**2 if mask & (1<<i) else 1)
            def transport(flip):
                def F(k):
                    value = 1
                    for a,z in enumerate(nu):
                        if k & (1<<a):
                            value *= (-z if a==flip else z)
                    return value
                return neg*F(mask)/F(mask^(1<<i))
            recovered = sum(z*(transport(-1)-transport(j))/2 for j,z in enumerate(nu))
            assert abs(recovered-goal)<1e-10
            count += 1
    print("Conditional reduction | mixed real and imaginary diagonal roots, basis products",count)


def radial():
    # Direct integration of class characters. No Bessel or ratio functions.
    M = 1<<14
    t = (np.arange(M)+0.5)*(pi/M)
    count = 0
    for k in (0.,0.5,3.,6.,18.,60.,180.,600.):
        w = np.exp(k*(np.cos(t)-1))*np.sin(t)**2
        p = 1-1.5/(4+k)
        a = [float(w @ (np.sin(d*t)/(d*np.sin(t)))/w.sum()) for d in range(1,49)]
        assert all(-1e-12<=x<=p**j+1e-12 for j,x in enumerate(a))
        if k>=3:
            assert a[1] >= 1-1.5/k-1e-12
        L = int(np.ceil(2*(4+k)))
        at_one = sum(d*d*x**L for d,x in enumerate(a,1))
        assert at_one <= 1.25+1e-11
        count += len(a)-1
        print("SU2 | k",k,"fundamental",format(a[1],'.8g'),"length",L,
              "partial density at identity",format(at_one,'.8g'))
    print("SU2 | numerical nonconstant multiplier comparisons",count)


def crossed():
    # The four quaternion basis elements implement Haar matrix orthogonality
    # for the defining representation. Additional unitaries are spectators.
    I = np.eye(2,dtype=complex)
    X = np.array([[0,1j],[1j,0]])
    Y = np.array([[0,1],[-1,0]],dtype=complex)
    Z = X @ Y
    basis = (I,X,Y,Z)
    def choices(axis,s):
        return tuple(np.cos(t)*I + np.sin(t)*axis for t in (s,-2*s))
    def test(V,U,label,cap):
        Vs, Us = list(product(*V)),list(product(*U))
        def entry(u,v):
            w = I
            for a,b in zip(v,u):
                w = w @ a @ b
            return w
        A = np.block([[entry(u,v) for v in Vs] for u in Us])/np.sqrt(len(Us)*len(Vs))
        norm = np.linalg.svd(A,compute_uv=False)[0]
        assert norm <= cap+1e-12
        print("SU2 |",label,"shape",A.shape,"direct SVD norm",format(norm,'.12g'),"bound",cap)
        return norm
    assert abs(test([basis],[basis],"one pair",.5)-.5)<1e-12
    V,U = [basis,choices(X,.214)],[choices(Y,.671),basis]
    test(V,U,"spectators",.5)
    test(V*2,U*2,"two consecutive groups",.25)


if __name__ == "__main__":
    neighbors()
    parity()
    marks()
    contraction()
    spheres()
    signed()
    radial()
    crossed()
