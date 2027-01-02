"""Independent integer-coordinate check of the E8 example. All roots are doubled."""
from itertools import combinations,product
from collections import Counter
s = [
 [ 0,-1, 1, 0,-1, 1,-1, 0],
 [-1, 0, 1, 0, 1,-1,-1, 0],
 [ 1, 1, 0, 0, 1, 1,-1, 0],
 [ 0, 0, 0,-2, 0, 0, 0, 1],
 [-1, 1, 1, 0, 0, 1, 1, 0],
 [ 1,-1, 1, 0, 1, 0, 1, 0],
 [-1,-1,-1, 0, 1, 1, 0, 0],
 [ 0, 0, 0, 1, 0, 0, 0, 2]]
def dot(x,y):
    return sum(a*b for a,b in zip(x,y,strict=True))
def act(x):
    return tuple(dot(row,x) for row in s)
def golden(x):
    z = tuple(a+b for a,b in zip(x,act(x),strict=True))
    assert all(a%2==0 for a in z)
    y = tuple(a//2 for a in z)
    assert len({a%2 for a in y})==1 and sum(y)%4==0
    return y
for i,row in enumerate(s):
    assert all(s[j][i]==row[j] for j in range(8))
    assert act(row)==tuple(5*int(j==i) for j in range(8))
    assert {j for j,e in enumerate(row) if (e+int(j==i))%2} == ({3,7} if i in (3,7) else {0,1,2,4,5,6})
print('S symmetric and S^2=5I. I+S parity has two complete blocks.')
print('(I+S)1',tuple(sum(row)+1 for row in s))
roots={v for v in product((-1,1),repeat=8) if sum(v)%4==0}
for i,j in combinations(range(8),2):
    for f,g in product((-2,2),repeat=2):
        roots.add(tuple(f*int(t==i)+g*int(t==j) for t in range(8)))
assert len(roots)==240 and all(dot(x,x)==8 for x in roots)
a={x for x in roots if dot(x,act(x))==-8}
b={x for x in roots if dot(x,act(x))==8}
assert a|b==roots and {golden(x) for x in a}==b
assert all(dot(golden(x),golden(x))==16 for x in b)
print('sizes and pairing',len(a),len(b),'image of inner equals outer, image of outer has norm squared 4')
# The normalized projected dot product is evaluated exactly in Q(sqrt(5)).
# On the outer shell divide (5A + B sqrt(5))/40 by 1+sqrt(5)/5.
# A=dot(x,y), B=dot(x,Sy) in doubled coordinates.
def count(x):
    return Counter((5*dot(x,y)-dot(x,act(y)),dot(x,act(y))-dot(x,y)) for y in b)
hist=count(next(iter(b)))
assert all(count(x)==hist for x in b)
print('For each outer root the counts by projected normalized dot (a+b sqrt(5))/32 are',sorted(hist.items()))
