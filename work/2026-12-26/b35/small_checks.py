"""Direct finite checks against the card statements, independent of the source algorithms."""
from collections import Counter
from itertools import product
from math import factorial

def mirror(n,b):
    rev=0
    while n:
        n,a=divmod(n,b)
        rev=rev*b+a
    return rev

for b in range(3,15):
    old=set()
    pred=[0]
    exact=[]
    width=1
    while b**width<=500000:
        now={n+mirror(n,b) for n in range(b**(width-1),b**width)}
        j=width
        shifts,seed=({1:1,2:1,4:1},(2,)) if b%2 else ({2:2,4:3,6:1},(3,4))
        pred.append(int(j in seed)+sum(c*pred[j-d] for d,c in shifts.items() if j>=d))
        observed=len(now&old)
        assert pred[j]==observed,(b,j,pred[j],observed)
        exact.append(observed)
        old=now
        width+=1
    print('01 base',b,'widths 1..',len(exact),'overlaps',exact)

# Count every assignment of colours and the common target, testing all the
# joint bounds on one row via symmetry of the omitted positions.
from fractions import Fraction
from math import comb
tested=0
for k in range(2,8):
    for q in range(2,5):
        p=Fraction(1,q)
        for t in range(1,k):
            hist=Counter()
            for cols in product(range(q),repeat=k):
                counts=Counter(cols)
                bytarget=Counter()
                for i,c in enumerate(cols):
                    if max(n-(v==c) for v,n in counts.items())<t:
                        bytarget[(sum(cols)-c)%q]+=1
                hist.update(bytarget[v] for v in range(q))
            assert max(hist)<=t
            tails=sum(comb(k-1,j)*p**j*(1-p)**(k-1-j) for j in range(t,k))
            for b in range(1,k+1):
                prob=Fraction(sum(comb(a,b)*n for a,n in hist.items()),comb(k,b)*q**(k+1))
                assert prob<=min(p**b,Fraction(comb(t,b),comb(k,b)))
                if b==1:
                    assert prob>=p*(1-q*tails)
                tested+=1
print('11 exact one-row checks',tested)

# Enumerate line counts using only the two necessary inequalities.
linepairs=[]
for h in range(1,11):
    for v in range(h,11):
        for g in range(6):
            for t in range(40):
                if t<=2*h*v+2*g and h+v+2*g+39-t<=10:
                    linepairs.append((h,v,g,t))
assert {p[:2] for p in linepairs}=={(4,5),(3,7),(4,6),(5,5)}
assert all(p[2]==0 for p in linepairs)
print('21 possible (h,v,g,t)',linepairs)
