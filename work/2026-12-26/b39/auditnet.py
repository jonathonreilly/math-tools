"""Diagnostic cross-check by forward differentiation and rational point evaluation only."""
from fractions import Fraction as Q
from math import comb
import re
from pathlib import Path
class Jet:
    def __init__(self,v,u=0,r=0):self.v,self.u,self.r=Q(v),Q(u),Q(r)
    def __add__(self,b):
        if not isinstance(b,Jet):b=Jet(b)
        return Jet(self.v+b.v,self.u+b.u,self.r+b.r)
    __radd__=__add__
    def __neg__(self):return self*(-1)
    def __sub__(self,b):return self+-b
    def __rsub__(self,b):return b+-self
    def __mul__(self,b):
        if not isinstance(b,Jet):b=Jet(b)
        return Jet(self.v*b.v,self.v*b.u+self.u*b.v,self.v*b.r+self.r*b.v)
    __rmul__=__mul__
    def inv(self):return Jet(1/self.v,-self.u/self.v**2,-self.r/self.v**2)
def point(x,y):
    s=Jet(x/(1-x),x/(1-x)); r=Jet(y/((1-x)*(1-y)),0,1)
    L=1+s; t=s*L.inv(); v=r*(L+r).inv(); z=1-v
    def coeff(a):
        def quad(z,A,B,C):return (1-z)*((1-z)*A+z*B)+z*((1-z)*B+z*C)
        return quad(t,*(quad(v,*a[i:i+3]) for i in (0,3,6)))*Q(1,1000000)
    F=coeff([118164,32537,3324,-101940,-42450,-14303,80893,36823,22389])
    H=coeff([21629,-20144,54,-70559,-24231,3647,104679,55469,41007])
    W=coeff([-1845060,-1971983,-1688218,-1252527,-1142356,-1151109,-612929,-715535,-703357])
    f=t*(2088*Q(1,1000000)*z+z*z*F)
    h=r*r*f+s*L*H
    B=Q(862478,1000000)+t*W
    S=B*L*L
    s,r,B=s.v,r.v,B.v
    q=1+s*s
    g0=r*S.u-q*S.r
    g1=S.r
    e2=2*f.v+r*f.r-g1**2/(8*S.v)
    e1=r*r*f.u-q*r*f.r+r*h.r-g0*g1/(4*S.v)
    e0=r*r*(h.u-(2*s*s+q)*f.v)-q*(r*h.r+2*h.v)+(1-s*s)*(1-S.v)-Q(10257,2000000)*q-g0*g0/(8*S.v)
    return B,8*B*e2/(x*(1-y)),8*B*(1-x)**4*(1-y)/x*(e2*e0-e1*e1/4)
def weights(m,x):return [comb(m,i)*x**i*(1-x)**(m-i) for i in range(m+1)]
base=Path('work/NetBase.lean').read_text()
def evalnet(name,m,n):
    p=int(re.search(r'def net'+name+' : Nat := (0x[0-9a-f]+)',base)[1],16)
    den=int(Path('work/net'+name+'.txt').read_text().splitlines()[0])
    assert p >> (304*(m+1)*(n+1)) == 0
    coeffs=[((p>>(304*i))%(1<<304))-(1<<288) for i in range((m+1)*(n+1))]
    assert all(abs(z)<1<<287 and z%(1<<200)==0 for z in coeffs)
    def ev(x,y):
        return sum(a*b*c for (a,b),c in zip(((a,b) for a in weights(m,x) for b in weights(n,y)),coeffs))/(den<<200)
    return ev
fs=[evalnet('B',3,2),evalnet('A',5,6),evalnet('D',12,13)]
for i in range(1,14):
    for j in range(1,15):
        x,y=Q(i,14),Q(j,15)
        assert tuple(f(x,y) for f in fs)==point(x,y),(i,j)
print('CHECKED diagnostic only. Exact forward derivatives agree with decoded B, A, D nets at 13 by 14 interior rational points. All packed inputs satisfy the stated digit bounds.')
