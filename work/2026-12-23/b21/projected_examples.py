"""Exact projected probes from finite path probabilities. Counting basis."""
from fractions import Fraction as F
from itertools import product
from math import isqrt

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def mul(A,B):
    return [[dot(row,col) for col in zip(*B)] for row in A]

def power(T,k):
    A=T
    for _ in range(1,k):
        A=mul(A,T)
    return A

def check(T,d):
    A=power(T,d)
    idx=range(len(T))
    norms=[dot(row,row) for row in A]
    # A common rescaling of all endpoint weights cancels in the path law.
    unit=1 if all(isqrt(q)**2==q for q in norms) else norms[0]
    r=[isqrt(q//unit) for q in norms]
    assert all(v*v*unit==q for v,q in zip(r,norms))
    U=[[F(x,v) for x in row] for v,row in zip(r,A)]  # actual U times sqrt(unit)
    paths={}
    for path in product(idx,repeat=2*d+1):
        weight=r[path[0]]*r[path[-1]]
        for i,j in zip(path,path[1:]):
            weight*=T[i][j]
        if weight:
            paths[path]=weight
    total=sum(paths.values())
    def E(fun):
        return sum(F(w,total)*fun(p) for p,w in paths.items())
    m=[E(lambda p:U[p[0]][i]) for i in idx]
    b=dot(m,m)
    L=E(lambda p:dot(U[p[0]],m)*dot(U[p[-1]],m))/(unit*b)
    scores=[]
    for s in range(d+1):
        K=0
        for z in idx:
            group=[(p,w) for p,w in paths.items() if p[s]==z]
            mass=sum(w for p,w in group)
            g=[sum(U[p[0]][i]*w for p,w in group)/mass for i in idx]
            vec=[x-y*dot(g,m)/b for x,y in zip(g,m)]
            f=[dot(u,vec)/unit for u in U]
            assert max(map(abs,f))<=1 and E(lambda p:f[p[0]])==0
            K+=F(mass,total)*E(lambda p:f[p[0]]*f[p[-1]])
        scores.append(K/L**2)
    assert all(a>=c for a,c in zip(scores,scores[1:]))
    # Independent matrix computation of the compressed second moment.
    P=[[int(i==j)-m[i]*m[j]/b for j in idx] for i in idx]
    M=power(T,4*d)
    B=mul(mul(P,M),P)
    assert scores[-1]==sum(dot(row,row) for row in B)/(unit*total*L)**2
    def trace(k):
        R=power(T,k)
        return sum(R[i][i] for i in idx)
    ratio=F(trace(8*d)**2, trace(16*d))
    assert 1<=ratio<=(1+scores[-1])**2
    print('states',len(T),'d',d,'paths',len(paths),'costs',[str(s) for s in scores],'ratio',ratio)
    return scores[-1]

check(((17,6,6),(6,17,6),(6,6,7)),1)
check(((5,1,1),(1,5,1),(1,1,5)),2)
assert check(((9,12),(12,16)),1)==0
assert check(((10,0,0),(0,1,0),(0,0,1)),1)<F(1,3000)
