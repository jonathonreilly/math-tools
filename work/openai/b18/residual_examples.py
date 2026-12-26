"""Finite checks of open-slab-residual.md. All arithmetic is rational.
Run from the reading directory with python3 -I work/residual_examples.py.
K stores the operator matrix. Its kernel for uniform measure is m*K.
"""
from fractions import Fraction as F


def matmul(x, y):
    return [[sum(a*b for a,b in zip(row,col,strict=True)) for col in zip(*y,strict=True)] for row in x]


def gram(rows):
    return matmul(rows, list(zip(*rows,strict=True)))


def trace(x):
    return sum(r[i] for i,r in enumerate(x))


def check(name, data):
    K=[[F(a) for a in row] for row in data]
    m=len(K)
    assert all(len(row)==m for row in K)
    assert all(K[i][j]==K[j][i]>0 for i in range(m) for j in range(m))
    u=list(map(sum,K))
    a=sum(u)/m
    S=[[w-x*y/(m*a) for w,y in zip(row,u,strict=True)] for row,x in zip(K,u,strict=True)]
    assert not any(map(sum,S))
    Ks=[None,K]
    for n in range(2,13):
        Ks.append(matmul(Ks[-1],K))
    def moment(n):
        return sum(map(sum,Ks[n]))/m
    P=moment(3)/moment(2)
    h=trace(matmul(S,S))/P**2
    assert h*P**2==trace(Ks[2])-2*moment(3)/a+(moment(2)/a)**2
    r=[w/a for w in u]
    b=sum(x*x for x in r)/m
    pi=[x*x/(b*m) for x in r]
    pairs=[(i,j) for i in range(m) for j in range(m)]
    prob={(i,j):K[i][j]/(a*m) for i,j in pairs}
    E={(i,j):m*K[i][j]/(a*r[i]*r[j])-1 for i,j in pairs}
    A=1+sum(pi[i]*pi[j]*E[i,j] for i,j in pairs)
    assert A==P/(a*b) and A>=1
    assert h*A**2==sum(pi[i]*pi[j]*E[i,j]**2 for i,j in pairs)
    for f in ([1]*m, [2*i-1 for i in range(m)]):
        g=[r[i]*f[i] for i in range(m)]
        cov=sum(prob[i,j]*g[i]*g[j] for i,j in pairs)-(sum(g[i]*r[i] for i in range(m))/m)**2
        assert cov==b*b*sum(pi[i]*pi[j]*f[i]*E[i,j]*f[j] for i,j in pairs)
        assert cov>=0
    for n in (2,4,6):
        # q <= sqrt(h) yields a square-root-free check at even n.
        ratio=trace(Ks[n])**2/trace(Ks[2*n])
        assert 1<=ratio<=(1+h**(n//2))**2
    print(f"CHECKED {name}, dimension {m}, h = {h}, 3000*h^3 <= 1 is {3000*h**3 <= 1}")
    return h


if __name__=="__main__":
    assert check("nonconstant rank one",gram([[1],[2],[4]]))==0
    check("small perturbation",gram([[10,1],[20,4],[30,1]]))
    check("three directions",gram([[1,3,4],[4,2,1],[2,6,2],[1,2,5]]))
    for M in (1,8,32):
        t=F(1,4)
        h=check("uniform modes", [[t*(i==j)+(1-t)/(M+1) for j in range(M+1)] for i in range(M+1)])
        assert h==M*t*t
        assert (3000*h*t**4<=1)==(M==1)
        print(f"CHECKED q = {t}, exact relative excited sum at n = 6 is {M*t**6}")
