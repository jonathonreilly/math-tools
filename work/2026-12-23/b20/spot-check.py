"""Deterministic stress checks of two algorithms and a floating-point spin walk."""
from fractions import Fraction
from itertools import product
from math import exp,log,fsum
import random, sys

def envelope():
    rng=random.Random(472)
    raw=[]
    buffer=[None]*51
    changes=[]
    size=tests=0
    def val(line,x):
        a,b=line
        return a*x+b
    def bend(j):
        a,b=buffer[j-1]
        c,d=buffer[j]
        return Fraction(b-d,c-a)
    for _ in range(1600):
        if raw and (len(raw)==50 or rng.randrange(2)):
            raw.pop()
            j,size,buffer_old=changes.pop()
            buffer[j]=buffer_old
        else:
            a=(raw[-1][0] if raw else -100)+rng.randrange(1,5)
            new=(a,rng.randrange(-24,25))
            raw.append(new)
            lo,hi=min(size,1),size
            while lo<hi:
                mid=(lo+hi)//2
                x=bend(mid)
                if val(new,x)<val(buffer[mid],x):
                    lo=mid+1
                else:
                    hi=mid
            changes.append((lo,size,buffer[lo]))
            buffer[lo]=new
            size=lo+1
        assert bool(raw)==bool(size)
        if not raw:continue
        points=[bend(i) for i in range(1,size)]
        assert points==sorted(set(points))
        for x in [-600,0,600,rng.randrange(-100,101),*points]:
            assert val(buffer[sum(t<=x for t in points)],x)==max(val(line,x) for line in raw)
            tests+=1
    print('472 exact maxima against all active lines including kinks:',tests)

def batch(d,r):
    m=7*r+6
    o,u,v,w=range(4)
    alpha=[4+2*i for i in range(2*r+1)]
    beta=[x+1 for x in alpha]
    theta=list(range(4*r+6,6*r+6))
    zeta=list(range(6*r+6,m))
    def point(a,x,y):
        t=[o]*d
        t[a]=x
        t[(a+1)%d]=y
        return tuple(t)
    P={}
    for a in range(d):
        for i in range(2*r+(a==0)):
            x,y=point(a,alpha[i],u),point(a,beta[i],u)
            P[x],P[y]=y,x
        for t in theta:
            x,y=point(a,v,t),point(a,w,t)
            P[x],P[y]=y,x
    assert len(P)==8*d*r+2 and all(P[y]==x for x,y in P.items())
    cases=0
    for a,k,mode in product(range(d),range(1,r+1),range(2)):
        allowed={}
        swap={}
        for i in range(k):
            j=(alpha,theta)[mode][i]
            swap[j],swap[zeta[i]]=zeta[i],j
            if mode==0:
                x,y,z=(point(a,t,u) for t in (alpha[i],zeta[i],beta[i]))
                allowed[x],allowed[y],allowed[z]=y,z,x
            else:
                for t in (theta[i],zeta[i]):
                    x,y=point(a,v,t),point(a,w,t)
                    allowed[x],allowed[y]=y,x
        def S(x):
            i=(a+mode)%d
            return x[:i]+(swap.get(x[i],x[i]),)+x[i+1:]
        for x in product(range(m),repeat=d):
            y=S(P.get(x,x))
            assert S(P.get(y,y))==allowed.get(x,x)
            cases+=1
    print('473 d, r, points tested across prescribed batches:',d,r,cases)

def spin(beta):
    n=300
    p=[0.0]+[1/(i*i) if i<=60 else 0.0 for i in range(1,n+1)]
    p=[v/fsum(p) for v in p]
    def entropy(f):
        return fsum(v*(2*log(i)-log(v)) for i,v in enumerate(f) if v>0)
    q=[0.0]*(n+1)
    term=p.copy()
    mass=exp(-beta)
    for j in range(180):
        nxt=[0.0]*(n+1)
        for i in range(1,n):
            if term[i]==0:continue
            q[i]+=mass*term[i]
            nxt[i-1]+=term[i]*(i-1)/(2*i)
            nxt[i+1]+=term[i]*(i+1)/(2*i)
        mass*=beta/(j+1)
        term=nxt
    assert abs(fsum(q)-1)<1e-12
    diff=entropy(q)-entropy(p)
    bound=max(fsum(p[:k+1])/(1+k*(k+1)/(2*beta)) for k in range(1,61))
    assert diff>bound
    print('471 extension: Poisson walk numerical spot check only, beta, gain, low-mode bound:',beta,round(diff,7),round(bound,7))
if "--spin-only" not in sys.argv:
    envelope()
    for d,r in product((2,3),(1,2)):batch(d,r)
for b in (1,4,16):spin(b)
