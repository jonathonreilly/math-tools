"""Independent finite tests on ordinary integer points and polynomial coefficients."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from fractions import Fraction as F
from math import factorial

def polygon(i,r,t):
    # Scale every vertex and every candidate point by the same denominator.
    m = r*(i-1)
    d = r*(r-2)
    a = d*t
    corners = [(-5*a,-a), ((m+1)*a,-a), ((m+1)*a,-(r-1)*a//r),
               (a,a//r), (-(r+2)*a//(r-2),-a//(r-2))]
    edges = [(x,y,X-x,Y-y) for (x,y),(X,Y) in zip(corners,corners[1:]+corners[:1])
             if (x,y)!=(X,Y)]
    inside = boundary = 0
    for j in range(-t,t//r+1):
        for k in range(-5*t,(m+1)*t+1):
            sep = min(u*(j*d-y)-v*(k*d-x) for x,y,u,v in edges)
            inside += sep>0
            boundary += sep==0
    assert boundary == t*(m+8), (i,r,t,inside,boundary)
    assert inside == 1+(i-1)*t*t+(m+8)*t*(t-1)//2, (i,r,t,inside,boundary)

def check_flow(n,q):
    @lru_cache(None)
    def ranks(m):
        return Counter(sum(x) for x in product(range(q+1),repeat=m))

    @lru_cache(None)
    def increments(x):
        m=len(x)
        if sum(x)==m*q:
            return (F(0),)*m
        if m==1:
            return (F(1),)
        k=m//2
        s,a=sum(x),sum(x[:k])
        def mass(t,j):
            return F(ranks(k)[j]*ranks(m-k)[t-j],ranks(m)[t])
        left=sum(mass(s,j)-mass(s+1,j) for j in range(a+1))/mass(s,a)
        assert 0<=left<=1
        return (tuple(left*p for p in increments(x[:k]))+
                tuple((1-left)*p for p in increments(x[k:])))

    incoming=defaultdict(F)
    for x in product(range(q+1),repeat=n):
        out=increments(x)
        assert sum(out)==int(sum(x)<n*q)
        for i,p in enumerate(out):
            if p:
                assert x[i]<q and p>0
                y=x[:i]+(x[i]+1,)+x[i+1:]
                incoming[y]+=p/ranks(n)[sum(x)]
    assert len(incoming)==(q+1)**n-1
    assert all(p==F(1,ranks(n)[sum(y)]) for y,p in incoming.items())
    return len(incoming)

# Two noncommuting operators are represented by formal words, newest letter first.
# Expand the Wick polynomials as ordinary powers before differentiating. Compare
# against independently enumerated one-letter contractions on the right.
lam=(F(2),F(5))
qv=(F(2,3),F(3,7))
chi=(F(1),F(2,5))
variance=tuple(x*y/2 for x,y in zip(lam,qv))

def wick(acc,word,letters,scale):
    a,b=letters.count(0),letters.count(1)
    def coeff(n,j,v):
        return F(factorial(n),factorial(n-2*j)*factorial(j))*(-v/2)**j
    for j in range(a//2+1):
        for k in range(b//2+1):
            acc[word,a-2*j,b-2*k] += scale*coeff(a,j,variance[0])*coeff(b,k,variance[1])

def wick_check(m):
    phi=defaultdict(F)
    phi[(),0,0]=F(1)
    lhs,rhs=defaultdict(F),defaultdict(F)
    for i in range(2):
        wick(rhs,(i,),(i,),chi[i]-1)
        wick(rhs,(i,i),(),chi[i]*qv[i]/2)
    for n in range(1,m+1):
        for seq in product(range(2),repeat=n):
            weight=chi[seq[0]]
            speed=F()
            for i in seq:
                speed+=lam[i]
                weight/=-speed
            w=seq[::-1]
            wick(phi,w,seq,weight)
            if n>=2:
                for j,i in enumerate(seq):
                    wick(rhs,(i,)+w,seq[:j]+seq[j+1:],-weight*variance[i])
            if n==m:
                for i in range(2):
                    wick(rhs,(i,)+w,seq+(i,),-weight)
    for (w,a,b),v in phi.items():
        lhs[w,a,b]-=(lam[0]*a+lam[1]*b)*v
        if a>=2:
            lhs[w,a-2,b]+=variance[0]*lam[0]*a*(a-1)*v
        if b>=2:
            lhs[w,a,b-2]+=variance[1]*lam[1]*b*(b-1)*v
        lhs[(0,)+w,a+1,b]-=v
        lhs[(1,)+w,a,b+1]-=v
    keys=set(lhs)|set(rhs)
    assert all(lhs[k]==rhs[k] for k in keys)
    return len(keys)

cases=list(product(range(2,7),range(3,9),range(1,9)))
for args in cases:
    polygon(*args)
print('CHECKED polygon seed, interior and boundary by half-planes:',len(cases),'triples, i=2..6 r=3..8 t=1..8')
tested=sum(check_flow(n,q) for n in range(1,6) for q in range(1,4))
print('CHECKED fixed balanced split before permutation, rational incoming probabilities:',tested,'nonbottom vertices, n=1..5 q=1..3')
print('CHECKED Wick identity, lengths 1..5, word and monomial coefficients by length:',[wick_check(m) for m in range(1,6)])
