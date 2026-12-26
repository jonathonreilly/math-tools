"""Check the periodic sine barriers using only exact rational lower bounds."""
from fractions import Fraction as F
from math import factorial

def atan_terms(q, n):
    return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(n))

# Machin's identity and alternating series, lower endpoint for pi
p = 16*atan_terms(5,8)-4*atan_terms(239,3)
assert p>F(314159,100000)
def lower_sin(x):
    return sum((-1)**i*x**(2*i+1)/factorial(2*i+1) for i in range(8))
def lower_ratio(x, anchor):
    ans=F(1)
    for a in residues:
        dist=min((x-a)%period,(a-x)%period)
        if not dist:
            assert x==anchor
            ans*= (2*p/period)**2
        else:
            value=lower_sin(p*dist/period)
            assert value>0
            ans*= (2*value)**2
    return ans if x==anchor else ans/(x-anchor)**2

for period,goal in [(12,F(68,100)),(36,F(54,1000))]:
    residues=sorted({(i*i+i*j+j*j)%period for i in range(period) for j in range(period)})
    print('period',period,'residues',residues)
    for a,b in zip(residues,residues[1:]+[period]):
        mid=F(a+b,2)
        for x in (F(a),mid):
            t=lower_ratio(x,F(a))
            assert t>goal
            if period==36 and F(29,2)<=x<=23:
                assert t>3
            print('node or midpoint',x,'lower bound in millionths',int(t*10**6))
    print('passed',str(goal))
