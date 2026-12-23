"""Exact finite test of the swap comparison on a noncommutative walk.
Run from the task directory with python3 -I -B work/finite-swaps.py.
One relative increment law describes the form on all functions by Haar averaging.
"""
from itertools import permutations
from collections import Counter
from fractions import Fraction as F

e = tuple(range(5))

def mul(a,b):
    return tuple(a[x] for x in b)

def inv(a):
    return tuple(a.index(x) for x in e)

def relative(a,b):
    return mul(inv(a),b)

def move(x,y,z):
    return mul(x,mul(inv(y),z))

def moved(a):
    return sum(i != x for i,x in enumerate(a))

G = [a for a in permutations(e) if sum(a[i] > a[j] for i in e for j in e if i < j) % 2 == 0]
C = [a for a in G if moved(a)==3]
assert len(G)==60 and len(C)==20
# Under the moving law every ordered pair here has the same weight.
raw = Counter(mul(mul(inv(b),a),mul(b,inv(a))) for a in C for b in C)
beta = min(F(raw[c],len(C)) for c in C)
print('Commutator counts per output grouped by moved symbols and count')
print(sorted(Counter((moved(x),raw[x]) for x in G).items()))
print('domination fraction',beta)
assert beta == F(3,10)
# Form the joint (middle,endpoint) law from transition weights.
w = {a:1 for a in C}
w[e] = len(C)
mass = sum(w.values())**2
end = Counter()
changed = Counter()
other = Counter()
swap_dist = [Counter(),Counter()]
third = Counter()
refresh = Counter()
for z in G:
    path = {y:w[y]*w.get(relative(y,z),0) for y in w}
    total = sum(path.values())
    end[z] = F(total,mass)
    if not total:
        continue
    for y,k in path.items():
        if not k:
            continue
        plus,minus = move(e,y,z),move(z,y,e)
        assert move(z,plus,e)==y and move(e,minus,z)==y
        changed[plus,z] += k
        other[minus,z] += k
        for i,u in enumerate((plus,minus)):
            swap_dist[i][relative(y,u)] += F(k,mass)
        third[relative(plus,minus)] += F(k,mass)
        for u,n in path.items():
            refresh[relative(y,u)] += F(k*n,total*mass)
    for y in G:
        assert changed[y,z]==other[y,z]==path.get(y,0)
for law in [end,third,refresh,*swap_dist]:
    assert sum(law.values())==1
    assert all(law[x]==law[inv(x)] for x in G)
assert swap_dist[0]==end==swap_dist[1]
assert all(third[x]==F(raw[x],mass) for x in G if x!=e)
# Independent check on all modes.  Build A directly by resampling and B
# by endpoint motion. Each matrix kills constants. Remove a common row and
# column to anchor f(e)=0. Strictly positive Schur pivots suffice.
def pivots(ratio):
    values = {x: (1-ratio)*(x==e)-refresh[x]+ratio*end[x] for x in G}
    assert sum(values.values())==0
    mat = [[values[relative(x,y)] for y in G[1:]] for x in G[1:]]
    for i,row in enumerate(mat):
        d = row[i]
        assert d>0,(i,d)
        yield d
        for j in range(i+1,len(mat)):
            v = mat[j][i]/d
            for k in range(i+1,len(mat)):
                mat[j][k] -= v*row[k]
c = F(1,2)+beta/32
piv = list(pivots(c))
print('All triple marginals and both swap forms agree exactly')
print('Comparison constant',c,'positive rational pivots',len(piv))
print('Minimum pivot',min(piv))
