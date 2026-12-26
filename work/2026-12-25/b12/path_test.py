"""Exact finite path checks. No external data or randomness."""
from itertools import product
from math import prod
from sympy import Matrix, Rational as Q, diag, eye, ones, zeros, factor

def test(K, m, c):
    n=K.rows
    assert K == K.T and K*ones(n,1)==ones(n,1)
    pts=list(product(range(n),repeat=m+1))
    N=len(pts)
    w=[prod(K[x[t], x[t+1]] for t in range(m))/n for x in pts]
    assert min(w)>0 and sum(w)==1
    I=eye(N)
    W=diag(*w)
    def expectation(keep):
        labels=[tuple(x[t] for t in keep) for x in pts]
        groups={k:[i for i,z in enumerate(labels) if z==k] for k in set(labels)}
        E=zeros(N)
        for inds in groups.values():
            mass=sum(w[i] for i in inds)
            for i in inds:
                for j in inds:
                    E[i,j]=w[j]/mass
        return E
    J=expectation([])
    P=[I-expectation([a for a in range(m+1) if a!=s]) for s in range(m+1)]
    E=[expectation([s]) for s in range(m+1)]
    actual=(E[0]*E[m]).trace()-1
    assert actual==(K**(2*m)).trace()-1
    for a,b in product(range(m+1),repeat=2):
        if abs(a-b)>1:
            assert P[a]*P[b]==P[b]*P[a]
    C=eye(m+1)
    for a in range(m):
        C[a,a+1]=C[a+1,a]=-c
        for out in product(range(n),repeat=m-1):
            mass=zeros(n)
            for x,p in zip(pts,w):
                if x[:a]+x[a+2:]==out:
                    mass[x[a],x[a+1]]=p
            # Sum of squared nonconstant conditional correlations.
            chi=sum(mass[i,j]**2/(sum(mass[i,:])*sum(mass[:,j]))
                    for i,j in product(range(n),repeat=2))-1
            assert 0<=chi<=c**2, chi
    assert all(C[:a,:a].det()>0 for a in range(1,m+2))
    def basis(X):
        cols=X.columnspace()
        return Matrix.hstack(*cols) if cols else zeros(N,0)
    def left(B):
        return (B.T*W*B).inv()*B.T*W
    def run(order):
        i,j=order[0],order[-1]
        G=(sum((P[t] for t in order[:-1]),zeros(N))+E[j]).inv()*(I-E[j])*E[i]
        assert sum((P[t]*G for t in order[:-1]),zeros(N))==(I-E[j])*E[i]
        spaces=[basis(P[t]*G) for t in order[:-1]]+[basis(P[j]*E[j])]
        h=Q(1)
        for t in range(m):
            a,b=order[t:t+2]
            B0,B1=spaces[t:t+2]
            # Project off the common image by projecting onto the sum of the two kernels.
            S=basis((I-P[a]).row_join(I-P[b]))
            R=P[b]*P[a]-I+S*left(S)
            F=left(B1)*R*B0
            adj=(B0.T*W*B0).inv()*F.T*(B1.T*W*B1)
            h*=((adj*F)**m).trace()
        return h/C.extract(order[:-1],order[:-1]).det()**(2*m)
    # Forward product with reverse product, raised to 2m to avoid radicals.
    bound=run(list(range(m+1)))*run(list(range(m,-1,-1)))
    assert actual**(2*m)<=bound
    if n==2 and m==2:
        assert actual**(2*m)==bound
    print('states',n,'edges',m,'neighbor cap',c,'endpoint HS^2',actual,
          'RHS power',2*m,'=',factor(bound),'equality',actual**(2*m)==bound)
test(Matrix([[7,1],[1,7]])/8,2,Q(3,5))
test(Matrix([[5,3,2],[3,4,3],[2,3,5]])/10,2,Q(1,3))
test(Matrix([[3,1],[1,3]])/4,3,Q(1,2))
