"""Independent small finite checks. Pure integer and rational arithmetic."""
from fractions import Fraction as F
from itertools import product
from math import gcd

def require(ok, case):
    if not ok:
        raise ValueError(case)

def square(m):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*m)] for row in m]

def trace(m):
    return sum(m[i][i] for i in range(len(m)))

def cost(m):
    """Counting-measure matrix of the kernel, divided by its HS norm implicitly."""
    d = [sum(z*z for z in row) for row in m]
    z = sum(d)
    b = square(m)
    p = F(sum(x*x for row in b for x in row), z*z)
    r = F(trace(m)**2, z)
    return d, z, b, p, r

def labeled(m, i, j):
    """One non-singleton label. Its within-label function space is a line."""
    d, z, b, p, r = cost(m)
    w = d[i]+d[j]
    c = F(b[i][i]**2+b[j][j]**2+2*b[i][j]**2, z*w)
    c += sum(F(b[l][l]**2,z*d[l]) for l in range(len(m)) if l not in (i,j))
    h = c / p
    # Direct two-row statistic evaluated without any eigenvalues or Gram lift.
    g = F(d[j]**2*m[i][i]**2 + d[i]**2*m[j][j]**2 -
          2*d[i]*d[j]*m[i][j]**2, d[i]*d[j]*w)
    # Independent computation by the actual conditional variances of projectors.
    e = F(d[i]*d[j],z*w)*sum((F(x*y,d[i])-F(u*v,d[j]))**2
                              for x,u in zip(m[i],m[j]) for y,v in zip(m[i],m[j]))
    require(0 <= g <= 1 and 1 <= h and p*h <= 1,(m,i,j,'basic'))
    require(e == 1-p*h,(m,i,j,'variance'))
    require(e <= g*((r+1)/2-p),(m,i,j,'compression'))
    return p,h,g,e,r

def three_state():
    n=0
    hit=0
    partial=0
    for a,b,c,d,e,f in product(range(1,5),repeat=6):
        m=square([[a,b,c],[b,d,e],[c,e,f]])
        for i,j in ((0,1),(0,2),(1,2)):
            p,h,g,loss,r=labeled(m,i,j)
            n+=1
            if h>1 and loss>0:
                partial+=1
            if g<h and 3000*(h-1)+g*(2+1501*(r-1))<=2:
                require(1501*p>=1500,(m,i,j,'budget'))
                hit+=1
    print('Exact three-state kernels and labels checked:', n)
    print('Cases with both a nonzero coarse part and a nonzero residual:',partial)
    print('Cases meeting the sufficient budget:', hit)

def signed_shift():
    # Direct census by original n and by reconstructed factor pairs using
    # the congruence alone, with all variable ranges imposed on both sides.
    pos,neg=0,0
    for sign in (-1,1):
        direct=set()
        crossed=set()
        for a,b,c in product(range(1,12),range(1,12),range(1,9)):
            if a==b or (b-a)%c:
                continue
            k=(b-a)//c
            if gcd(a,k)!=1:
                continue
            for n in range(1,13):
                u,ru=divmod(a*n-sign,c)
                v,rv=divmod(b*n-sign,c)
                if ru==rv==0 and 1<=u<=18 and 1<=v<=18:
                    direct.add((a,b,c,u,v,n))
            for u in range(1,19):
                v,rv=divmod(b*u+sign*k,a)
                if rv or not 1<=v<=18:
                    continue
                n,rn=divmod(c*u+sign,a)
                require(rn==0,(a,b,c,k,u,v))
                if 1<=n<=12:
                    crossed.add((a,b,c,u,v,n))
        require(direct==crossed,('signed shift',sign))
        pos+=sum(a<b for a,b,*_ in crossed)
        neg+=sum(a>b for a,b,*_ in crossed)
        print('Exact factorizations, sign',sign,'count',len(direct))
    print('Ordered lags, positive and negative:',pos,neg)

def peeling(D,dim,offset=()):
    """Represent an edge by its initial vertex and its direction."""
    if dim==1:
        return []
    axis=len(offset)
    verts=list(product(range(D),repeat=dim-1))
    steps=[]
    # Parent decrements the first nonzero coordinate, so total depth is sum.
    for v in sorted(verts,key=sum,reverse=True):
        if sum(v)==0:
            continue
        k=next(i for i,t in enumerate(v) if t>0)
        w=v[:k]+(v[k]-1,)+v[k+1:]
        steps.append(((offset+(D-1,)+w,axis,axis+1+k),(offset+(D-1,)+v,axis)))
    for t in range(D-1,0,-1):
        for v in verts:
            for b in range(axis+1,axis+dim):
                steps.append(((offset+(t-1,)+v,axis,b),(offset+(t,)+v,b)))
    return steps+peeling(D,dim-1,offset+(0,))

def geometric_check():
    from collections import Counter
    for D in (3,4,5,6,7,8):
        def step(v,a):
            return v[:a]+((v[a]+1)%D,)+v[a+1:]
        def edges(p):
            v,a,b=p
            return ((v,a),(step(v,a),b),(step(v,b),a),(v,b))
        pairs=peeling(D,4)
        counts=Counter(e for p,l in pairs for e in edges(p))
        require(len({p for p,l in pairs})==len(pairs)==3*(D**4-1),('count',D))
        for p,l in pairs:
            require(l in edges(p) and counts[l]==1,('not a free edge',D,p,l))
            counts.subtract(edges(p))
        require(not any(counts.values()),('unremoved edge',D))
        print('Torus side',D,'free-link eliminations',len(pairs))

if __name__=='__main__':
    three_state()
    signed_shift()
    geometric_check()
