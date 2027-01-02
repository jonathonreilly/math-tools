"""Rational diagnostic only. Enumerate paths without using a conditional kernel formula."""
from fractions import Fraction as Q
from itertools import product
from math import isqrt
def dot(u,v):
    return sum(a*b for a,b in zip(u,v))
def mul(A,B):
    return tuple(tuple(dot(row,col) for col in zip(*B)) for row in A)
def outer(a,b):
    return tuple(tuple(x*y for y in b) for x in a)
def norm2(A):
    return sum(dot(row,row) for row in A)
def subtract(a,b):
    return tuple(x-y for x,y in zip(a,b))
def check(T):
    n=len(T)
    states=range(n)
    r=[isqrt(dot(x,x)) for x in T]
    assert all(v*v==dot(x,x) for v,x in zip(r,T))
    U=[tuple(Q(x,v) for x in row) for row,v in zip(T,r)]
    paths={(i,j,k):r[i]*T[i][j]*T[j][k]*r[k] for i,j,k in product(states,repeat=3)}
    total=sum(paths.values())
    def expect(test, subs=paths):
        return sum(Q(w)*test(*path) for path,w in subs.items())/sum(subs.values())
    def mean(subs):
        return tuple(expect(lambda i,j,k:U[i][a],subs) for a in states)
    m=mean(paths)
    b=dot(m,m)
    cost=[]
    for s in (0,1):
        def score(z):
            vec=subtract(mean({p:w for p,w in paths.items() if p[s]==z}),m)
            f=[dot(v,vec) for v in U]
            return expect(lambda i,j,k:f[i]*f[k])-expect(lambda i,j,k:f[i])*expect(lambda i,j,k:f[k])
        scores=[score(z) for z in states]
        cost.append(expect(lambda *p:scores[p[s]]))
    T2=mul(T,T)
    T4=mul(T2,T2)
    T8=mul(T4,T4)
    C=[subtract([Q(x,total) for x in row],v) for row,v in zip(T4,outer(m,m))]
    assert cost[0]>=cost[1]==norm2(C)
    ratio=Q(norm2(T4)**2,norm2(T8))
    assert 1<=ratio<=(1+cost[1]/b**2)**2
    print('row norms',r,'b',b,'H0/b^2',cost[0]/b**2,'H1/b^2',cost[1]/b**2,'trace ratio',ratio)
check(((6,8),(8,15)))
check(((9,12),(12,16)))
check(((17,6,6),(6,17,6),(6,6,7)))
