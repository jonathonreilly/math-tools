"""Check Lemma 8 of the four-qutrit extension. No author data or code."""
from itertools import product, permutations, combinations, combinations_with_replacement
from fractions import Fraction as F
from math import gcd

words = list(product(range(3), repeat=4))
pos = {w:i for i,w in enumerate(words)}
labels = [tuple(w.count(a) for a in range(3)) for w in words]
def dot(v,w):
    return sum(a*b for a,b in zip(v,w))
def add(v,w,a=1,b=1):
    return [a*x+b*y for x,y in zip(v,w)]
def unit(i):
    return [int(i==j) for j in range(81)]
def perm(s):
    p = list(range(4))
    for i,j in zip(s,s[1:]+s[:1]):
        p[int(i)-1] = int(j)-1
    return tuple(pos[tuple(w[h] for h in p)] for w in words)
def apply(v,idx):
    return [v[i] for i in idx]
def sym(s,alt=False,central=False):
    terms = []
    for order in permutations(s):
        p = list(range(4))
        for a,b in zip(s,order):
            p[int(a)-1] = int(b)-1
        sign = (-1)**sum(x>y for x,y in combinations(p,2))
        fixed = sum(a==b for a,b in zip(s,order))
        idx = [pos[tuple(w[h] for h in p)] for w in words]
        c = 1+3*(fixed-1) if central else sign if alt else 1
        terms.append((c,idx))
    return lambda v: [sum(a*v[r[j]] for a,r in terms) for j in range(81)]

central = sym('1234',central=True)  # 24 times the projector onto [4]+[31]
r123,r12,r34 = map(sym,['123','12','34'])
c14,c13,c24,c134 = (sym(s,True) for s in ('14','13','24','134'))
s,t,u = (perm(cycle) for cycle in ('1234','123','234'))
def mix(v):
    for k,p in [(2,u),(3,t),(2,s)]:
        v = add(v,apply(v,p),k,1)
    return v

def primitive(v):
    d = gcd(*v)
    return [x//d for x in v] if d>1 else v

def ortho(v,basis):
    # If v has a right-hand side, apply the same operations to that coordinate.
    for r in basis:
        a = dot(r[:-1],v[:-1])
        if a:
            v = primitive(add(v,r,dot(r[:-1],r[:-1]),-a))
    if any(v[:-1]):
        basis.append(primitive(v))
    else:
        assert v[-1]==0

space = {}
target = []
for i,c in enumerate(labels):
    v = unit(i)
    a,b,d = r123(c14(v)),r12(r34(c13(c24(v)))),r12(c134(v))
    # Work with the image g times the initial subspace. No inverse or oblique projection.
    z = mix(add(add(add(central(v),a,1,-3),b,1,2),d,1,3))
    ortho(z+[0],space.setdefault(c,[]))
    ortho(mix(d)+[0],target)
basis = [(c,v[:-1]) for c,vs in space.items() for v in vs]
assert len(basis)==54 and len(target)==3
x = next(v[:-1] for v in target if all(labels[i]==(2,1,1) for i,k in enumerate(v[:-1]) if k))
U = dot(x,x)
print('Dimension',len(basis),'target dimension',len(target),'integer direction norm squared',U)

for cut,bound in zip(['1','2','3','4','12','13','14'],[7,4,4,7,7,5,17]):
    a = [int(h)-1 for h in cut]
    def join(row,col):
        r,c = iter(row),iter(col)
        return pos[tuple(next(r) if j in a else next(c) for j in range(4))]
    minors = []
    for r,s in combinations(product(range(3),repeat=len(a)),2):
        for t,u in combinations(product(range(3),repeat=4-len(a)),2):
            i,j,k,l = join(r,t),join(s,u),join(r,u),join(s,t)
            if tuple(add(labels[i],labels[j]))==(4,2,2):
                minors.append((i,j,k,l))
    assert len(set(tuple(sorted(p)) for i,j,k,l in minors for p in [(i,j),(k,l)]))==2*len(minors)
    coeff = [x[i]*x[j]-x[k]*x[l] for i,j,k,l in minors]
    rows = []
    for (c,v),(d,w) in combinations_with_replacement(basis,2):
        if tuple(add(c,d))!=(4,2,2):
            continue
        row = [v[i]*w[j]+v[j]*w[i]-v[k]*w[l]-v[l]*w[k] for i,j,k,l in minors]
        ortho(row+[2*dot(v,x)*dot(w,x)-dot(row,coeff)],rows)
    # The real symmetric matrices of the minors are orthonormal. Least residual via
    # the mutually orthogonal row equations on the correction to the projection.
    cost = 1 - F(dot(coeff,coeff),U**2) + sum(F(r[-1]**2,U**2*dot(r[:-1],r[:-1])) for r in rows)
    assert 0 <= cost < bound
    print('cut', cut, 'minors', len(minors), 'independent', len(rows), 'norm squared', cost, '<',bound)
