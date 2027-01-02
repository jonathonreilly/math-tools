"""Small exact test using full tensors and a separate exterior-power calculation."""
from fractions import Fraction as Q
from itertools import combinations,permutations
from functools import reduce

def mat(n,f): return tuple(tuple(f(i,j) for j in range(n)) for i in range(n))
def eye(n): return mat(n,lambda i,j:int(i==j))
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def transpose(x): return tuple(zip(*x))
def mul(x,y):
    yt=transpose(y)
    return tuple(tuple(dot(row,col) for col in yt) for row in x)
def scale(x,c): return tuple(tuple(c*t for t in row) for row in x)
def sub(x,y): return mat(len(x),lambda i,j:x[i][j]-y[i][j])
def tr(x): return sum(x[i][i] for i in range(len(x)))
def trmul(x,y): return sum(dot(a,b) for a,b in zip(x,transpose(y)))
def wedge(x):
    pairs=list(combinations(range(len(x)),2))
    def entry(i,j):
        a,b=pairs[i]
        c,d=pairs[j]
        return x[a][c]*x[b][d]-x[a][d]*x[b][c]
    return mat(len(pairs),entry)
def tensor(x):
    n=len(x)
    return mat(n*n,lambda i,j:x[i//n][j//n]*x[i%n][j%n])
def trial(rho,proj):
    n=len(rho)
    sw=mat(n*n,lambda i,j:int(i==n*(j%n)+j//n))
    full=mul(scale(sub(eye(n*n),sw),Q(1,2)),tensor(rho))
    small=wedge(rho)
    assert tr(full)==tr(small)==(1-trmul(rho,rho))*Q(1,2)
    ar=[]
    for e in proj:
        assert mul(e,e)==e==transpose(e)
        c=mul(mul(e,rho),e)
        a=trmul(full,tensor(e))
        assert a==trmul(small,wedge(e))==(tr(c)**2-trmul(c,c))*Q(1,2)
        ar.append(a)
    a=sum(ar)/len(proj)
    ps=[sub(eye(len(small)),wedge(e)) for e in proj]
    avg=mat(len(small),lambda i,j:sum(p[i][j] for p in ps)*Q(1,len(ps)))
    u=trmul(small,reduce(mul,[avg]*3))
    norms={}
    for i,j,k in permutations(range(len(ps)),3):
        w=reduce(mul,[ps[i],ps[j],ps[k]])
        b=trmul(small,mul(transpose(w),w))
        if len(norms)<3:
            r=reduce(mul,[sub(eye(n*n),tensor(proj[z])) for z in (i,j,k)])
            assert trmul(full,mul(transpose(r),r))==b
        norms[i,j,k]=b
    b=sum(norms.values())/len(norms)
    t=tr(small)
    assert t-3*a<=u and 3456*u<=816*t+1320*(t+b)
    assert 55*t<=55*b+432*a
    print('mass',t,'compression',a,'triples',b,'third',u,'orders',len(norms))
# Positive kernel with noncommuting conditional projections. Every E fixes constants.
rho=scale(((5,1,1),(1,4,2),(1,2,3)),Q(1,12))
def merge(i,j):
    v=[int(k==i)-int(k==j) for k in range(3)]
    return sub(eye(3),mat(3,lambda a,b:Q(v[a]*v[b],2)))
trial(rho,[merge(i,j) for i,j in combinations(range(3),2)]*4)
# A two-dimensional invariant subspace of the sign examples.
rho=((Q(3,4),0),(0,Q(1,4)))
const=((1,0),(0,0))
trial(rho,[const]+[eye(2)]*11)
trial(rho,[const]*12)
