"""Finite checks for family 161. Run python3 -I work/complex.py path/to/complex.tex."""
import itertools
from collections import Counter
from pathlib import Path
import re
import sys

table = Path(sys.argv[1]).read_text().splitlines()
rows = [r.split("&") for r in table if re.fullmatch(r"\d+\s*&.*&[01]{3}\\\\", r)]
assert len(rows) == 22
faces, bits, opp = {}, {}, {}
for k, row in enumerate(rows):
    j,a,b,c,l,m,n = map(int, row[:-1])
    assert j == k
    faces[j] = (a,b,c)
    opp[j] = (l,m,n)
    bits[j] = row[-1][:3]
points = set().union(*faces.values())
assert points == set(range(13))
pairs = lambda j: list(itertools.combinations(faces[j],2))
edges = {e for j in faces for e in pairs(j)}
assert len(edges) == 33
U = {}
for e in edges:
    js = [j for j in faces if e in pairs(j)]
    assert len(js) == 2
    for j in js:
        assert set((j,opp[j][pairs(j).index(e)])) == set(js)
    U[e] = set(itertools.product(e,js))
hist = Counter(sum(x != y for x,y in zip(bits[j],bits[l])) for j in faces for l in opp[j] if j < l)
assert min(hist) >= 1 and max(hist)>1 and sum(hist.values())==33
print("Rows, points, pairs, separation histogram", len(rows), len(points), len(edges), sorted(hist.items()))
# Find orders by growing each class independently of the supplied order.
for k,b in itertools.product(range(3),'01'):
    js = {j for j in faces if bits[j][k]==b}
    assert len(js)==11
    order = [min(js)]
    new = set(faces[order[0]])
    while len(order)<len(js):
        j = next(j for j in sorted(js-set(order)) if len(set(faces[j])-new)==1
                 and set(opp[j]).intersection(order))
        new.update(faces[j])
        order.append(j)
    assert new==points
    print("Exposure",k,b,order)
# Vertex 13+j stands for face j. Run incidence refinement directly.
N = {i: {13+j for j in faces if i in faces[j]} for i in points}
N.update({13+j:set(faces[j]) for j in faces})
color = {i:int(i>=13) for i in N}
counts=[2]
for _ in range(len(N)):
    names = {}
    color = {i:names.setdefault((color[i],tuple(sorted(color[k] for k in N[i]))),len(names)) for i in N}
    counts.append(len(names))
    if counts[-1] == len(N):
        break
assert len(N)==counts[-1]==35
print("Incidence refinement",counts)
M = {}
for j in faces:
    for i in faces[j]:
        c = (i,j)
        e,f = [e for e in pairs(j) if i in e]
        assert U[e]&U[f]=={c}
        M[c]=U[e]|U[f]
        assert len(M[c])==7
assert len(M)==66
for g in edges:
    assert set.intersection(*(M[c] for c in U[g])) == U[g]
# Sign moment via direct enumeration, theta=1/2, shared bit 0, Gamma bits 1..6.
# Common denominator 512 for the mixture, scales 1 and 2 respectively.
for sigma in (-1,1):
    states=[]
    for support,sign,scale in [(127,sigma,1),(126,-sigma,2)]:
        for neg in range(128):
            if neg & ~support:
                continue
            weight=scale*(2+sign*(-1)**((neg&126).bit_count()))
            states.append((support,neg,weight))
    def moment(a,b):
        return sum(w*(-1)**(((a^b)&neg).bit_count()) for s,neg,w in states if (a|b)&~s == 0)
    assert moment(0,0)==512
    assert all(moment(a,0)==0 for a in range(1,128))
    assert moment(15,113)==128*sigma
print("All supports and both seven-bit laws at theta=1/2 verified.")
