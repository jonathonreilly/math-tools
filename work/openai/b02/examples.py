"""Finite checks for the two hand deductions in the cards. Python stdlib only."""
from fractions import Fraction as F
from itertools import product, combinations, permutations
from math import prod

def pivots(rows, width):
    """Rational elimination returning reduced rows and pivot count."""
    t = [[F(x) for x in r] for r in rows]
    k = 0
    for col in range(width):
        u = next((i for i in range(k, len(t)) if t[i][col]), None)
        if u is None:
            continue
        t[u], t[k] = t[k], t[u]
        t[k] = [x / t[k][col] for x in t[k]]
        for i in range(len(t)):
            if i != k and t[i][col]:
                t[i] = [v - t[i][col]*w for v,w in zip(t[i],t[k])]
        k += 1
    return t,k

def det(M,I,J):
    ans=0
    for p in permutations(J):
        inv=sum(a>b for i,a in enumerate(p) for b in p[i+1:])
        ans+=(-1)**inv*prod(M[i][j] for i,j in zip(I,p))
    return ans

def rank_check():
    # Index subsets by bit masks. A cut contributes the rank in the open band.
    ids=range(3)
    sets=[tuple(i for i in ids if m>>i&1) for m in range(8)]
    candidates=[(m,n) for m,I in enumerate(sets) for n,J in enumerate(sets) if len(I)==len(J)]
    levels=[-1,0,2]
    tariffs=list(product(levels,repeat=3))
    costs={v:[sum(v[i] for i in I) for I in sets] for v in tariffs}
    jobs=[]
    for u,v in product(tariffs,repeat=2):
        bands=[]
        for lo,hi in zip(levels,levels[1:]):
            m=sum(1<<i for i in ids if u[i]<=lo)
            n=sum(1<<i for i in ids if v[i]>=hi)
            bands.append((m,n,hi-lo))
        jobs.append((costs[u],costs[v],bands))
    checked=0
    for vals in product((0,1),repeat=9):
        M=[vals[3*i:3*i+3] for i in ids]
        ranks={(m,n):pivots([[M[i][j] for j in J] for i in I],len(J))[1]
               for m,I in enumerate(sets) for n,J in enumerate(sets)}
        feasible=[(m,n) for m,n in candidates if det(M,sets[m],sets[n])]
        for costs_u,costs_v,bands in jobs:
            integral=sum(ranks[m,n]*length for m,n,length in bands)
            best=max(costs_v[n]-costs_u[m] for m,n in feasible)
            assert integral==best, (M,costs_u,costs_v,integral,best)
            checked+=1
    print("Threshold rank: 512 binary 3 by 3 matrices, 729 assignments each, logs in {-1,0,2}.")
    print("Rational rank integral equals maximum over nonzero determinant expansions:",checked,"cases.")

def priority_check():
    # Direct moment-system inversion, without building Legendre polynomials.
    for a in range(1,13):
        G=[[F(1,i+j+1) for j in range(a)] for i in range(a)]
        rows,k=pivots([row+[1] for row in G],a)
        assert k==a
        c=[row[-1] for row in rows]
        S=sum(map(abs,c))
        prob=[abs(x)/S for x in c]
        assert sum(prob)==1
        z=[prob[j]*(int(c[j]>0)-F(1,2)) for j in range(a)]
        integral=sum(z[i]*z[j]*G[i][j] for i,j in product(range(a),repeat=2))
        assert integral>0 and sum(z)**2/integral==a*a
        if a==2:
            assert prob==[F(1,4),F(3,4)]
            mass=sum(p/(j+1) for j,p in enumerate(prob))
            fresh=sum(p/(j+1) for j,p in enumerate(prob) if c[j]>0)/mass
            assert (mass,fresh,integral)==(F(5,8),F(3,5),F(1,64))
            print("Two readers: fresh mass",mass,"fresh probability of one",fresh,"integral",integral)
    print("Priority extremizers: direct rational moment systems attain a^2 for a=1 through 12.")

if __name__=="__main__":
    priority_check()
    rank_check()
    print("PASS — finite cases, no general theorem inferred.")
