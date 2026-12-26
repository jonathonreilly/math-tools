"""Finite checks independent of the authors' software. Invoke with python3 -I."""
from fractions import Fraction as F
from itertools import product, permutations
from math import prod

def closures():
    points = range(8)
    bits = [1, 2, 4]
    families = 0
    transfers = scans = 0
    for mask in range(1, 256, 2):
        E = [x for x in points if (mask >> x) & 1]
        if any((a & b) not in E for a in E for b in E):
            continue
        families += 1
        c = {}
        for y in points:
            rows = [x for x in E if (x & y) == y]
            if rows:
                c[y] = min(rows, key=int.bit_count)
        for param in [(2, 2, 2), (2, 3, 5)]:
            p = {i:F(1, d) for i,d in zip(bits, param)}
            pi = {y:prod(p[i] if y & i else 1-p[i] for i in bits) for y in points}
            for base in [1,2]:
                W = {x:base**(3-x.bit_count()) for x in E}
                mass = {x:W[x]*pi[x] for x in E}
                norm = sum(mass.values())
                fibre_mass = {x:sum(pi[y] for y in c if c[y] == x) for x in E}
                law = {y:mass[x]*pi[y]/(fibre_mass[x]*norm) for y,x in c.items()}
                assert sum(law.values()) == 1
                for i in bits:
                    q = sum(mass[x] for x in E if x & i)/norm
                    u = sum(law[y] for y in c if c[y] & i and not y & i)
                    escape = sum(mass[x] for x in E if (x|i) not in c)/norm
                    lost = sum(law[y]/p[j] for j in bits for y in c
                               if (c[y] & j) and not y & j and not c[y & ~i] & j)
                    assert q-p[i] <= u-p[i]*escape-(1-p[i])*lost
                    transfers += 1
                for order in permutations(bits):
                    # Direct Markov transitions from rows, independent of the proposed density.
                    a = {y:mass.get(y,F(0)) for y in points}
                    for i in order:
                        b = {y:F(0) for y in points}
                        for y in c:
                            if c[y & ~i] & i:
                                b[y | i] += a[y]*p[i]
                                b[y & ~i] += a[y]*(1-p[i])
                            else:
                                b[y] += a[y]
                        a = b
                    ratio = {y:a[y]/pi[y] for y in points}
                    assert all(ratio[y] >= ratio[y|i] for y in points for i in bits)
                    for y,x in c.items():
                        g = [i for t,i in enumerate(order)
                             if c[(y & sum(order[:t])) | (x & sum(order[t+1:]))] & i]
                        assert ratio[y] == W[x]*prod(p[i] for i in g)
                    scans += 1
    print("closure families",families,"transfer inequalities", transfers,"scan distributions",scans)

def occupancy(q):
    n = q+1
    masks = [sum(1 << (i*n+j) for i,j in enumerate(p)) for p in permutations(range(n))]
    # For n=3,4 any two distinct permutations agree in at most two positions.
    # Record the maximal family and exact union for every allowed support.
    checked = 0
    Q,mu = q*n,max(2,q-1)
    for allowed in range(1 << (n*n)):
        t = union = 0
        for m in masks:
            if (m & allowed) == m:
                t += 1
                union |= m
        if t == 0 or union != allowed:
            continue
        h = union.bit_count()-n
        first = (q**3-q-1)*h-Q*(t-1)
        assert first > 0 or first == 0 and (h,t) in [(0,1),(Q,q**3-q)]
        if t >= 2:
            assert h >= mu
            second = (q**3-q-2)*(h-mu)-(Q-mu)*(t-2)
            assert second > 0 or second == 0 and (h,t) in [(mu,2),(Q,q**3-q)]
        checked += 1
    print("permutation arrays q", q,"attainable supports", checked)

def digits():
    sizes = (4,4,2)
    universe = list(product(*(range(n) for n in sizes)))
    trivial = frozenset([universe[0]])
    seen = {trivial}
    todo = [trivial]
    while todo:
        C = todo.pop()
        for y in universe:
            if y in C:
                continue
            D = frozenset(tuple((a+b*t)%n for a,b,n in zip(x,y,sizes)) for t in range(4) for x in C)
            if D not in seen:
                seen.add(D)
                todo.append(D)
    widths = [v.bit_length()-1 for v in sizes]
    slots = [(i,j) for i in range(3) for j in range(widths[i])]
    for C in seen:
        dual = [a for a in universe if all(sum(x[i]*a[i]*(4//sizes[i]) for i in range(3)) % 4 == 0 for x in C)]
        for order in permutations(range(3)):
            marked = []
            prior = 1
            for pos,i in enumerate(order):
                now = len({tuple(x[t] for t in order[:pos+1]) for x in C})
                k = (now//prior).bit_length()-1
                marked.extend((i,j) for j in range(widths[i]-k,widths[i]))
                prior = now
            comp = [slot for slot in slots if slot not in marked]
            primal_words = {tuple((x[i] >> j) & 1 for i,j in marked) for x in C}
            dual_words = {tuple((x[i] >> (widths[i]-1-j)) & 1 for i,j in comp) for x in dual}
            assert len(primal_words) == len(C) == 2**len(marked)
            assert len(dual_words) == len(dual) == 2**len(comp)
    print("complementary digits subgroups",len(seen),"order tests",6*len(seen))

if __name__ == '__main__':
    closures()
    occupancy(2)
    occupancy(3)
    digits()
