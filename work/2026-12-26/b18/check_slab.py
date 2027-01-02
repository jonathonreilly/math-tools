"""Two iid hidden chains with a memoryless readout. Exact non-Wilson check."""
from fractions import Fraction as Q
from itertools import product

# Spin stays with probability 3/4. Independent readout is correct with probability 4/5.
# Thus the temporal edge has q=1/2, beta=log(3)/2, after ignoring a common factor.
l, m, k = 2, 8, 2
length=2*l+2
q=Q(1,2)
states=(0,1)
words=list(product(states, repeat=length))
P=((Q(3,4),Q(1,4)),(Q(1,4),Q(3,4)))
O=((Q(4,5),Q(1,5)),(Q(1,5),Q(4,5)))

def evolve(v):
    return tuple(v[0]*P[0][b]+v[1]*P[1][b] for b in states)

def forward(word):
    v=(Q(1,2),Q(1,2))
    for y in word:
        v=evolve(v)
        v=tuple(v[b]*O[b][y] for b in states)
    return v

# F[w,h] = Prob(record w, hidden right endpoint h) by direct propagation.
F=[forward(w) for w in words]
marg=list(map(sum,F))
assert sum(marg)==1
# A second implementation sums all hidden paths with integer weights.
paths=list(product(states, repeat=length))
weights=[3**sum(i==j for i,j in zip(p,p[1:])) for p in paths]
def enumerate_hidden(w):
    rows=[a*4**sum(i==j for i,j in zip(p,w)) for p,a in zip(paths,weights)]
    denom=2*4**(length-1)*5**length
    return tuple(Q(sum(a for p,a in zip(paths,rows) if p[-1]==b),denom) for b in states)

assert F==[enumerate_hidden(w) for w in words]
# For increasing slab gaps, compute the joint Pearson sum without diagonalization.
for t in (m,2*m):
    pearson=Q(0)
    for i,v in enumerate(F):
        for _ in range(t//2):
            v=evolve(v)
        row=Q(0)
        for j,u in enumerate(F):
            joint=2*(u[0]*v[0]+u[1]*v[1])  # second word indexed backwards
            row+=joint
            indep=marg[i]*marg[j]
            pearson+=(joint-indep)**2/indep
        assert row==marg[i]
    observed=(1+pearson)**k-1
    # Independent spectral path: each centered hidden spin has eigenvalue q.
    # The visible emission has no memory and produces only zero extra modes.
    z=sum((a-b)**2/(a+b) for a,b in F)
    assert observed==(1+q**t*z**2)**k-1
    full=(1+q**t)**k-1
    first=2*(full-((1+q**t*z)**k-1))
    assert 0 < full-observed <= first
    # Here eta=log(3), C=(2+3 sqrt(2))^2 < 40.
    upper=Q(2*40,t//2+1)*((1+q**(t//2))**k-1)
    assert first<=upper
    print('m',t,'full',float(full),'observed',float(observed),
          'loss',float(full-observed),'two one-sided losses',float(first),
          'coarse upper',float(upper))
print('All 64 word marginals, 4096 joints per separation and both spectral identities passed exactly.')
