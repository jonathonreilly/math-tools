# Recompute the six-variable sector loads from the incident oriented faces.
from fractions import Fraction as Q
from math import gcd,lcm
from functools import reduce
vertices=dict(C=(24,-24),D=(24,24),c=(8,-8),d=(8,8),M=(18,0),L=(9,0),R=(12,-3),S=(12,3))
triangles="CDM MRS LRS Lcd CMR DMS CRc DSd cRL dSL".split()
def edge(x,y):
    return ''.join(sorted([x,y]))
def diff(x,y):
    return tuple(Q(a-b,24) for a,b in zip(vertices[x],vertices[y]))
def area(x,y,z):
    a,b=diff(y,x)
    c,d=diff(z,x)
    return a*d-b*c
def around(face):
    return [edge(x,y) for x,y in zip(face,face[1:]+face[0])]
def coeffs(x,y):
    opp=[next(z for z in t if z!=x and z!=y) for t in triangles if x in t and y in t]
    assert len(opp)==2
    p,q=sorted(opp,key=lambda z:area(x,y,z),reverse=True)
    assert area(x,y,p)>0 and area(x,q,y)>0
    k=area(y,p,q)/(area(x,y,p)*area(x,q,y))
    return tuple(k*z for z in (1,*diff(y,x)))
free='DM MR MS cR dS LS'.split()
def eliminate(values):
    w={edge(*x):v for x,v in zip(free,values)}
    w['CD']=0
    for t in 'CDM CMR DMS MRS CRc DSd LRS cRL dSL Lcd'.split():
        edges=around(t)
        missing,=[j for j in edges if j not in w]
        w[missing]=-sum(w[j] for j in edges if j!=missing)
    for t in triangles: assert sum(w[j] for j in around(t))==0
    return w
def loads(values,x):
    wt=eliminate(values)
    result=[Q(0)]*3
    for e,w in wt.items():
        if x in e and w:
            y=e.replace(x,'')
            for i,a in enumerate(coeffs(x,y)): result[i]+=w*a
    return result
target=[1,8,-8,7,-7,8]
assert all(w==0 for e,w in eliminate(target).items() if e in ('Cc','Dd','cd','RS'))
print('Cprime=c Dprime=d Rprime=S')
print('free',free)
print('target',eliminate(target))
for x in 'MLRS':
    cols=[loads([int(i==j) for i in range(6)],x) for j in range(6)]
    for i,row in enumerate(zip(*cols)):
        den=lcm(*(v.denominator for v in row))
        nums=[int(a*den) for a in row]
        div=reduce(gcd,nums) or 1
        scaled=[a//div for a in nums]
        print(x, i, Q(div,den), 'times', scaled)
    assert loads(target,x)==[0,0,0]
for x in 'CDcd':print(x,*loads(target,x))
