"""Independent small-size data check. Count from ordered deletions and from full orbits."""
from collections import Counter
from itertools import permutations, combinations
from math import comb, factorial, lcm

def standardize(xs):
    ranks = {x:j for j,x in enumerate(sorted(xs))}
    return tuple(ranks[x] for x in xs)
def digit_sign(xs):
    u,v,w,t = xs[-4:]
    return (-1)**((v<u)+(w<u)+(t<u)+(t<w))
def quadratic(pi,n):
    k=len(pi)
    i,j=sorted(pi[-2:])
    orientation=1 if pi[-2]<pi[-1] else -1
    c2=2*orientation*(j-i)*(i+1-k+j)
    c3=0
    for rank in range(k+1):
        base=tuple(u+(u>=rank) for u in pi)
        for t in range(k-3,k+1):
            c3+=digit_sign(base[:t]+(rank,)+base[t:])
    h=n-k
    a=(k+1)*(k+2)*(k-3)*(k-2)*digit_sign(pi)
    b=(k+2)*(k-2)*c3
    return comb(n-4,k-4)*(a+b*h+h*(h-1)*c2)

for n in range(4,9):
    seq=Counter()
    windows=Counter()
    for x in permutations(range(n)):
        s=digit_sign(x)
        seq[x]=s
        for k in range(4,n+1):
            for i in range(n-k+1):
                windows[standardize(x[i:i+k])]+=s
    for k in range(n,3,-1):
        assert len(seq)==factorial(k)
        smaller=Counter()
        roots=0
        for pi,value in seq.items():
            assert windows[pi]!=0
            # Every k-subsequence is produced in (n-k)! deletion orders.
            assert value*factorial(k+2)*(k-3)*(k-2)==factorial(n-k)*factorial(n)*quadratic(pi,n)
            roots+=int(value==0)
            if value==0:
                assert k%4!=0
            if k>4:
                for i in range(k):
                    smaller[standardize(pi[:i]+pi[i+1:])]+=value
        print('n',n,'k',k,'classical and consecutive patterns each',len(seq),'zero classical witnesses',roots,flush=True)
        if n==8 and k==5:
            assert seq[(2,0,4,1,3)]==0
        seq=smaller

def orbit_from(code):
    for t in range(lcm(*range(1,len(code)+1))):
        pool=list(range(len(code)))
        yield tuple(pool.pop((a+t)%len(pool)) for a in code)
def orbit_count(code):
    tot=0
    for x in orbit_from(code):
        for idx in combinations(range(8),5):
            tot+=standardize([x[j] for j in idx])==(2,0,4,1,3)
    return tot
zero=(0,)*8
first=orbit_count(zero)
for i in range(7):
    code=zero[:i]+(1,)+zero[i+1:]
    second=orbit_count(code)
    if first!=second:
        print('31524 at n=8. Orbit length',lcm(*range(1,9)),'code',zero,'sum',first,'code',code,'sum',second)
        break
else:
    raise ValueError('inconclusive second witness')
print('PASS. Finite exact enumeration only.')
