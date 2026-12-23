"""Exact finite examples. Run from the deliverable directory with python3 -I."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb, prod

def mean(values):
    vals=list(values)
    return sum(vals,Q()) / len(vals)

def condition(values, labels):
    acc=defaultdict(list)
    for x,label in zip(values,labels):
        acc[label].append(x)
    out={k:mean(v) for k,v in acc.items()}
    return [out[k] for k in labels]

def dot(a,b):
    return mean(x*y for x,y in zip(a,b))

def centered(a,b,r):
    return [x-r*y for x,y in zip(a,b)]

def ci(x,y,z):
    cz=Counter(z)
    cxz=Counter(zip(x,z))
    cyz=Counter(zip(y,z))
    joint=Counter(zip(x,y,z))
    return all(n*cz[c]==cxz[a,c]*cyz[b,c] for (a,b,c),n in joint.items())

def separators():
    points=list(range(4))
    data=list(product(product((-1,1),repeat=4),points))
    U=[u for u,i in data]
    V=[(i,u[i]) for u,i in data]
    F=[Q(sum(u),2) for u in U]
    G=[x for i,x in V]
    r=dot(F,G)
    assert mean(F)==mean(G)==0 and dot(F,F)==dot(G,G)==1
    assert r==Q(1,2)
    assert condition(F,V)==[r*x for x in G] and condition(G,U)==[r*x for x in F]
    def line(u,i,mask):
        return tuple((j,u[j]) for j in points if j in {i,i^mask})
    views=[[line(u,i,k) for u,i in data] for k in (1,2,3)]
    assert all(ci(U,V,z) for z in views)
    assert all(ci(views[i],views[j],v) for v in (U,V) for i in range(3) for j in range(i))
    def compute(views):
        a=[condition(F,z) for z in views]
        b=[condition(G,z) for z in views]
        p=[centered(x,G,r) for x in a]
        q=[centered(x,F,r) for x in b]
        def pairs(x):
            return sum(dot(x[i],x[j]) for i in range(3) for j in range(i))
        M=sum(dot(centered(F,x,1),centered(G,y,1)) for x,y in zip(a,b))
        A=[f+2*r*g-sum(t) for f,g,t in zip(F,G,zip(*a))]
        B=[g+2*r*f-sum(t) for f,g,t in zip(F,G,zip(*b))]
        err=[centered(x,y,1) for x,y in zip(a,b)]
        L=pairs(p)+pairs(q)+M
        assert 2*(L-(1-r)*(2*r-1))==dot(A,A)+dot(B,B)+sum(dot(t,t) for t in err)
        return pairs(p),pairs(q),M
    assert compute(views)==(0,0,0)
    bad=compute([views[0],[u[0] for u in U],[i for i,x in V]])
    assert bad[2]!=0
    print('176 | 64 equally weighted outcomes. Conditional independence and singular pair checked. r =',r,'and both pair sums vanish.')
    print('176 | Imperfect views. Balance holds with C_p, C_q, M =',*(str(x) for x in bad))

def cube():
    pts=list(product(range(2),repeat=3))
    # The self-dual space on a two-point line consists of constant pairs.
    lines=[sum(1<<i for i,x in enumerate(pts) if x[:axis]+x[axis+1:]==v)
           for axis in range(3) for v in product(range(2),repeat=2)]
    words=[0]
    for t in lines:
        words.extend([x^t for x in words])
    target=1
    errors=Counter(bin(w^target).count('1') for w in words)
    assert min(errors)==3*2-4-1==1 and len(set(words))==128
    print('193 | Binary cube. Exhausted',len(words),'choices with',len(set(words)),'distinct sums, minimum distance',min(errors))

def twists():
    # S3 acts on each axis of a 3 by 3 square. A swap exchanges the copies.
    # The transfer at half time has ratio 1 on constants, u on their
    # complement and v on one extra invariant line.
    pts=list(product(range(3),repeat=2))
    perms=list(permutations(range(3)))
    group=[tuple(pts.index((b[y],a[x]) if s else (a[x],b[y])) for x,y in pts)
           for a,b,s in product(perms,perms,(0,1))]
    H=[tuple(pts.index((a[x],y)) for x,y in pts) for a in perms]
    assert len(set(group))==72 and set(H)<=set(group)
    u,v=Q(1,400),Q(1,100)
    mat=[[Q(1,9)*(1-u)+u*(i==j) for i in range(9)] for j in range(9)]
    def square(t):
        return [[sum(x*y for x,y in zip(row,col)) for col in zip(*t)] for row in t]
    def trace(t,g,extra):
        return sum(row[j] for row,j in zip(t,g))+extra
    m2=square(mat)
    m4=square(m2)
    a=mean(trace(mat,g,v) for g in group)
    b=mean(trace(m2,g,v*v) for g in group)
    assert (a,b)==(1+v,1+v*v)
    d=a*a/b-1
    var=mean((trace(mat,g,v)/a-1)**2 for g in H)
    z=trace(m2,range(9),v**2)
    full=trace(m4,range(9),v**4)
    assert z-b<=a*a*var and d<=Q(1,50) and var<=Q(1,5000)
    assert z-1<=Q(1,3000) and z*z/full-1<=Q(1,1500)
    print('196 | 72 symmetries, 6 twists, 10 states. d =',d,'v =',var,'z-1 =',z-1,'one doubling ratio minus one =',z*z/full-1)

def levels():
    # Average of a half-lazy walk on adjacent transpositions is positive.
    n=10
    I=tuple(range(n))
    support=[I]*(n-1)+[I[:i]+(i+1,i)+I[i+2:] for i in range(n-1)]
    prodwalk=[tuple(a[j] for j in b) for a,b in product(support,repeat=2)]
    def getprofile(rows):
        counts=[sum(i==x for i,x in enumerate(row)) for row in rows]
        T=[mean(prod(f-j for j in range(r)) for f in counts) for r in range(n//2+1)]
        b=[sum((-1)**(k-j)*comb(k,j)*T[j] for j in range(k+1)) for k in range(len(T))]
        return T,b
    T,b=getprofile(support)
    U,u=getprofile(prodwalk)
    assert all(0<=y<=x*x and x>=0 for x,y in zip(b,u))
    trials=0
    for l in range(1,len(T)):
        for m in range(1,l+1):
            for t in range(1,m+1):
                for s in range(1,t+1):
                    upper=(T[t]-1)**2*max(Q(comb(m,k),comb(t,k)**2) for k in range(1,s+1))+Q(m,l)**(s+1)*(U[l]-1)
                    assert U[m]-1<=upper
                    trials+=1
    print('196 | Lazy adjacent swaps on 10 letters. Tuple traces from fixed points, levels by finite differences.',trials,'interpolations checked.')

if __name__=='__main__':
    separators()
    cube()
    twists()
    levels()
