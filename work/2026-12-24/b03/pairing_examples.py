"""Exact finite countertests. Run with python3 -I -B work/pairing_examples.py."""
from fractions import Fraction as F
from itertools import product,combinations_with_replacement

def dot(u,v):
    return sum(a*b for a,b in zip(u,v,strict=True))

# Compute with twice the invariant tensors, in their ambient 16 coordinates.
def eps(i,j):
    return j-i
tensors=tuple(zip(*((eps(i,j)*eps(k,l),eps(i,k)*eps(l,j),eps(i,l)*eps(j,k))
                    for i,j,k,l in product(range(2),repeat=4))))
x,y,z=tensors
assert [[dot(p,q) for q in tensors] for p in tensors]==[[4,-2,-2],[-2,4,-2],[-2,-2,4]]
def plane(a,b):
    return tuple(a*i+b*(j-k) for i,j,k in zip(x,y,z,strict=True))
def norm2(u):
    return dot(u,u)
# Two exterior labels. A is a normalized sum of two outer products of
# 32-dimensional vectors. Cross-label matrix elements are left intact.
states=[(plane(a,b),plane(c,d)) for a,b,c,d in product((-1,0,1),repeat=4)]
count=rankone=saturated=reject=wrong=0
for u,v in combinations_with_replacement(states,2):
    U,V=u[0]+u[1],v[0]+v[1]
    nu,nv,uv=norm2(U),norm2(V),dot(U,V)
    T=nu+nv
    if not T:
        continue
    count+=1
    loss=1-F(nu**2+nv**2+2*uv**2,T**2)
    area=F(0)
    unmatched=F(0)
    pooled=[0,0,0]
    for b,c in zip(u,v,strict=True):
        trace=norm2(b)+norm2(c)
        if trace==0:
            continue
        # Gram area of the two vectors is the determinant on the plane.
        wedge=norm2(b)*norm2(c)-dot(b,c)**2
        area+=F(wedge,T*trace)
        weights=[dot(h,b)**2+dot(h,c)**2 for h in tensors]
        pooled=[i+j for i,j in zip(pooled,weights,strict=True)]
        total=sum(weights)
        assert total==6*trace
        match=F(norm2(weights),total**2)
        assert F(1,3)<=match<=F(1,2)
        shortfall=F(3*trace,2*T)*(F(1,2)-match)
        assert shortfall==F(wedge,T*trace)
        unmatched+=shortfall
    assert area==unmatched and 2*area<=loss
    if area>0 and 2*area==loss:
        saturated+=1
    if 1600*area>1:
        reject+=1
        assert 800*loss>1
    if loss==0:
        rankone+=1
        assert area==0
        naive=F(3,2)*(F(1,2)-F(norm2(pooled),sum(pooled)**2))
        if 1600*naive>1:
            wrong+=1
assert saturated and wrong and rankone and reject
print("Pairs of ternary coefficient vectors, unordered with repetitions, excluding both zero",count)
print("Pure cases",rankone)
print("Sharp positive lower bounds",saturated)
print("First-axis rejections passing independent loss check",reject)
print("False rejections of pure cases after illicit pooling",wrong)
