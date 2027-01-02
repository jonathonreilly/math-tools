"""Independent finite checks by full tables. No sampling or external packages."""
from collections import defaultdict
from itertools import product
from math import sqrt, isclose, log
from fractions import Fraction
from pathlib import Path

def near(a,b):
    assert abs(a-b)<2e-12, (a,b)
def le(a,b):
    assert a<=b+2e-12, (a,b)
I=range(3)
J=list(product(I,repeat=2))
passed=0
n=0
for a,b,c,d,e,f in product(range(3),repeat=6):
    k=((a,b,c),(b,d,e),(c,e,f))
    r=[sum(x*x for x in row) for row in k]
    if not all(r):
        continue
    n+=1
    z=sum(r)
    p={(i,j):k[i][j]**2/z for i,j in J}
    m=[i/z for i in r]
    q={(i,j):m[i]*m[j] for i,j in J}
    g={ix:sqrt(p[ix]/q[ix]) for ix in J}
    h=1-sum(q[ix]*g[ix] for ix in J)
    # Direct cycle sum, not the projector expression.
    purity=sum(k[i][j]*k[j][l]*k[l][t]*k[t][i] for i,j,l,t in product(I,repeat=4))/z**2
    le((1-h)**4,purity)
    le(purity,1-h)
    kk={(i,j):sum(k[i][l]*k[l][j] for l in I) for i,j in J}
    for bins in ((0,0,0),(0,1,0),(0,1,1),(0,0,1),(0,1,2)):
        rows={i:[j for j in I if bins[j]==i] for i in set(bins)}
        mass={i:sum(m[j] for j in row) for i,row in rows.items()}
        pair=lambda i,j:(bins[i],bins[j])
        joint=defaultdict(float)
        fit=defaultdict(float)
        for ix in J:
            tag=pair(*ix)
            joint[tag]+=p[ix]
            fit[tag]+=q[ix]*g[ix]/(mass[tag[0]]*mass[tag[1]])
        tail=sum(q[ix]*(g[ix]-fit[pair(*ix)])**2 for ix in J)
        hc=1-sum(sqrt(x*mass[i]*mass[j]) for (i,j),x in joint.items())
        eta2=sum((x-mass[i]*mass[j])**2/(mass[i]*mass[j]) for (i,j),x in joint.items())
        one_end=1-sum(sum(sum(k[y][x]*sqrt(m[x]/mass[u]) for x in row)**2 for y in I)
                      for u,row in rows.items())/z
        redraw=sum(q[i,j]/mass[bins[i]]*(1-kk[i,j]/sqrt(r[i]*r[j])) for i,j in J if bins[i]==bins[j])
        near(redraw,one_end)
        le(one_end,tail)
        le(tail,2*one_end)
        le(2*h,3*tail+eta2)
        le(2*h,6*redraw+eta2)
        le(4*h,(4+2*sqrt(2))*(hc+tail))
        le(max(hc,tail/2),1-purity)
        if 6*redraw+eta2<=2/6001:
            le(-log(purity),1/1500)
        passed+=1
print("CHECKED symmetric 3x3 kernels with entries in {0,1,2} and nonzero rows",n)
print("All five partitions per kernel, cases",passed)
print("Passed direct cycle, conditional fit, one-end projection, redraw, coarse factor and positive mean tests. Floating tolerance 2e-12.")
# Finite signs. Compute the row sum and fourth trace directly for the full tensor,
# using rational single-site amplitudes a,c on the unit circle.
a,c=Fraction(12,13),Fraction(5,13)
for n in range(1,5):
    words=list(product((-1,1),repeat=n))
    L=len(words)
    def entry(x,y):
        v=Fraction(1,L)
        for i,j in zip(x,y):
            v*=a+c*i*j
        return v
    mat=[[entry(x,y) for x in words] for y in words]
    sq=[[sum(z*w for z,w in zip(x,y)) for y in mat] for x in mat]
    assert sum(sq[i][i] for i in range(L))==1
    assert sum(t*t for row in sq for t in row)==(1-(2*a*c)**2/2)**n
    for j in range(n+1):
        avg=Fraction(0)
        for i,x in enumerate(words):
            for k,y in enumerate(words):
                if x[:j]==y[:j]:
                    avg+=sq[i][k]*Fraction(2**j,L)
        assert avg==a**(2*(n-j))
print("CHECKED rational sign powers 1 through 4 and all prefix lengths by direct matrix products, a=12/13, c=5/13.")
# Check feasibility and exact sign of the three-point example using the mean.
for n in [4, 10, 100, 1000]:
    e=Fraction(1,n)
    q=(1-e**4)/2
    w=-(1-e-q)/(e-e**4)
    assert 1-e+e*w==q+e**4*w
    assert (1-e)+e*w*w > n/20
print("CHECKED signed obstruction at four rational scales. All retained means agree.")
