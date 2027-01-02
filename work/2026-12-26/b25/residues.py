"""Separate checks from the definitions, without reading any deposited code."""
from fractions import Fraction as F
from math import gcd,lcm
def rho(x):
    t=x
    sums={}
    value=0
    factor=F(1)
    while t not in sums:
        sums[t]=(value,factor)
        value+=t*factor
        t=(2*t)%1
        factor/=2
    start,scale=sums[t]
    return start+(value-start)/(1-factor/scale)
for a in [1,8,10,17]:
    prefixes=[]
    for n in range(1024):
        scaled=sum(i*2**(10-i) for i in range(1,11) if (n >> (10-i))&1)
        rem=1024*a-9*scaled
        if 0<=rem<=108:
            prefixes.append((n,rem))
    assert all(r in (38,70) for n,r in prefixes)
    direct=[n for n in range(3072) if rho(F(n,3072))==F(a,9)]
    assert direct==[3*n+(1 if r==38 else 2) for n,r in prefixes]
    print(a, 'prefixes', prefixes, 'points times 3072',direct)
# Verify proposed chains by a separate divisibility check of each jump
# against the cumulative lcm of all *other* terms.
last=2200
lp=[next((p for p in range(2,n+1) if n%p==0),99999) for n in range(last+1)]
hist={}
for n in range(1,last+1):
    s=1
    chain=[]
    while s<=n:
        j=next((i for i in range(n,s-1,-1) if lp[i]>max(i-s,n-i)),None)
        if j is None:break
        assert all(gcd(i,j)==1 for i in range(s,n+1) if i!=j)
        chain.append(j)
        s=j+1
    if n<last:
        assert s==n+1
        hist[len(chain)]=hist.get(len(chain),0)+1
    else:print('previous lengths',hist,'last chain',chain)
J=list(range(s,last+1))
d=[lcm(*(gcd(i,j) for i in J if i!=j)) for j in J]
M=lcm(*d)
den=(s-1)*lcm(*J)
assert d[-2:]==[3,440] and den==(s-1)*M*__import__('math').prod(j//q for j,q in zip(J,d))
print('shared',d,M,den)
# Work backward on the difference of labels 0 and 437. Before the last
# step, sum over full classes of the previous lifts. Drop a y mod 440
# only if the resulting entire vector is zero. Earlier steps use positive
# counts without centering. A periodic block is reused arithmetically.
def weights(y):
    return [sum(((x+y)%440==0)-((x+y)%440==437) for x in range(r,2199,3)) for r in range(3)]
def prefix(y):
    v=[1]*2184
    v[(y-1)%2184]=0
    for i in range(1,16):
        p=len(v)
        q=d[i]
        N=J[i-1]
        t,r=divmod(N,p*q)
        w=[t*sum(v)]*q
        if r>p*q//2:
            w=[(t+1)*sum(v)]*q
            for x in range(r,p*q):
                w[(x+y)%q]-=v[x%p]
        else:
            for x in range(r):
                w[(x+y)%q]+=v[x%p]
        v=w
    return v
diff=0
for y in range(440):
    w=weights(y)
    if not any(w):continue
    val=sum(sum(i*j for i,j in zip(w,prefix(a))) for a in range(y,M,440))
    print('class',y,w,'parity',val%2)
    diff+=val
print('0 minus 437 numerator',diff)
assert diff==1739
