"""Bounded exhaustive tests. No computation here establishes a general theorem."""
from functools import lru_cache
from itertools import product
from fractions import Fraction
from collections import Counter

def words(n):
    return (''.join(s) for s in product('01',repeat=n))

def dual(w):
    return w[::-1].translate(str.maketrans('01','10'))

# Root-restricted trees are counted at the root. Stacks instead cut into consecutive forests.
@lru_cache(None)
def R(i,w):
    return sum(F(w[:j])*X(dual(i),w[j+1:]) for j,c in enumerate(w) if c==i)

def X(i,w): return R(i,w) if w else 1
def F(w): return R('0',w)+R('1',w) if w else 1
def H(w): return X(dual(w[0]),w[1:])

@lru_cache(None)
def forest(w):
    if not w: return {'':1}
    counts=Counter()
    for i in '01':
        for j in range(1,len(w)+1):
            a=R(i,w[:j])
            if a:
                for s,b in forest(w[j:]).items():
                    counts[i+s]+=a*b
    return counts

nGram=0
for n in range(2,10):
    for w in words(n):
        for k in range(1,n):
            u,v=w[:k],dual(w[k:])
            a,b=forest(u),forest(v)
            assert H(w)==sum(t*b.get(s,0) for s,t in a.items())
            assert (H(w)**2==H(u+dual(u))*H(v+dual(v)))==(u==v)
            nGram+=1
assert R('0','00')==1
print('01 Gram and equality, ordered cuts through length 9',nGram)

cycles=fixed=0
for n in range(3,14):
    for k in range(1,min((n-1)//2,5)+1):
        for b in product((0,1),repeat=n):
            if sum(b)==0 or sum(b)==n:continue
            sums=[sum(b[j%n] for j in range(i-k,i+k+1)) for i in range(n)]
            lo=max(v for v,c in zip(sums,b) if not c)+1
            hi=min(k,min(v for v,c in zip(sums,b) if c))
            cycles+=1
            if lo<=hi:
                fixed+=hi-lo+1
                period=next(j for j in range(1,n+1) if b[j:]+b[:j]==b)
                assert period<=k*(k+1)
print('06 word/radius pairs checked',cycles,'nonconstant fixed instances',fixed)

# Enumerate sparse deletion choices independently of the Poisson argument.
for n in range(2,7):
    counts=Counter()
    for u in product(range(7),range(11),range(13)):
        kept=tuple(i for i in range(n) if i not in u)
        if len(kept)==2:counts[kept]+=1
    assert len(set(counts.values()))<=1
    assert sum(counts.values())==n*(n-1)//2*counts[(0,1)]
print('08 pair exchangeability for deletion primes 7,11,13 at sizes 2 through 6')

# Evaluate the entire state recursion on basis faults, also when the mask changes at the end.
def triggered(r,R,b,c,e):
    a=[int(b==0)]
    for j in range(R-1):
        a.append((int(b==j+1)+(int(e==j) if r[j] else a[j]))%2)
    y=[x^int(i==c) for i,x in enumerate(a)]
    v=[y[0],y[1]^(r[0]*y[0])]
    v.extend(y[j]^(r[j-1]*y[j-1])^((1-r[j-2])*y[j-2]) for j in range(2,R))
    v.append(y[-1]^((1-r[-1])*y[-2]))
    return {j for j,x in enumerate(v) if x}

masks=0
for rounds in range(2,10):
    for mask in product([0,1],repeat=rounds-1):
        masks+=1
        for j in range(rounds):
            assert triggered(mask,rounds,j,-1,-1)=={j,j+1}
            if j+1<rounds:
                assert triggered(mask,rounds,-1,j,-1)=={j,j+2-mask[j]}
                assert triggered(mask,rounds,-1,-1,j)==({j+1,j+2} if mask[j] else set())
            else:
                assert triggered(mask,rounds,-1,j,-1)=={j,j+1}
print('20 single faults, reset masks through 9 rounds',masks)

# The elementary scalar inequality in the triangle tangent argument.
def A(x): return 2*x**3/(1+3*x**2)
for j in range(201):
    x=Fraction(j,100)
    assert (A(x)+A(2-x)-1)*(1+3*x**2)*(1+3*(2-x)**2)==3*(x-1)**4
print('23 quartic numerator at 201 distinct rational points, degree at most 5')
print('done')
