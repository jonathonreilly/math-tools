"""Check the proposed Haar pivots using the actual incidence lists of periodic faces."""
from itertools import product
from math import prod

def check(side):
    V = prod(side)
    def step(x, i, sign=1):
        return x[:i]+((x[i]+sign) % side[i],)+x[i+1:]

    sites = list(product(*(range(n) for n in side)))
    edges = {(x,i) for x in sites for i in range(4)}
    tree, loops = set(), set()
    pivots = {}
    for x,i in edges:
        wrap = x[i] == side[i]-1
        candidates = [j for j, v in enumerate(x) if v and (j != i if wrap else j<i)]
        if not candidates:
            (loops if wrap else tree).add((x,i))
            continue
        j = min(candidates)
        key = step(x,j,-1), min(i,j), max(i,j)
        assert key not in pivots
        pivots[key]=(x,i)
    assert len(loops)==4 and len(tree)==V-1 and len(pivots)==3*V-3
    # Check tree connectivity without using the coordinate recursion.
    reached = {(0,)*4}
    while len(reached) < V:
        old = len(reached)
        for x,i in tree:
            y=step(x,i)
            if x in reached or y in reached:
                reached.update((x,y))
        assert len(reached)>old
    # A pivot may be made only if the other three edges are already determined.
    known = tree | loops
    rounds = 0
    while pivots:
        made = set()
        for (x,i,j), edge in pivots.items():
            face = {(x,i),(step(x,i),j),(step(x,j),i),(x,j)}
            assert edge in face and len(face)==4
            if face-known == {edge}:
                made.add((x,i,j))
        assert made
        known.update(pivots.pop(key) for key in made)
        rounds += 1
    assert known == edges
    print(side,'tree',len(tree),'free loops',len(loops),'face pivots',len(known)-len(tree)-len(loops),'rounds',rounds)

for D in [3,4,6]:
    for j in range(5):
        check((2*D,)*j+(D,)*(4-j))
check((3,5,4,7))
