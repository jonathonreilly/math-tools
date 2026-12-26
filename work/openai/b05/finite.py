"""Exact small instances, using edge sets and connected components directly."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations, product

V = tuple(range(4))
edges = list(combinations(V, 2))
zero = (0,) * len(V)
bound = 5


def components(vertices, links):
    groups = {v: {v} for v in vertices}
    for i, j in links:
        joined = groups[i] | groups[j]
        for v in joined:
            groups[v] = joined
    return set(frozenset(c) for c in groups.values())


def subsets(items):
    for size in range(len(items) + 1):
        yield from combinations(items, size)


def pressure(graph, q):
    u = 1 - q
    poly = defaultdict(Q)
    configurations = []
    for active in subsets(graph):
        blocks = components(V, active)
        weight = 1
        for edge in active:
            weight *= edges.index(edge) + 1
        configurations.append((blocks, weight * q ** len(blocks)))
        for chosen in subsets(tuple(blocks)):
            support = set().union(*chosen)
            powers = tuple(int(i in support) for i in V)
            poly[powers] += weight * (-u) ** len(chosen)
    norm = poly[zero]
    F = {a: b / norm for a, b in poly.items()}
    # -log F as sum (1-F)^j/j, only retaining total degrees <= bound.
    power = {zero: Q(1)}
    coeff = defaultdict(Q)
    for j in range(1, bound + 1):
        out = defaultdict(Q)
        for left, l in power.items():
            for right, r in F.items():
                if right != zero and sum(left) + sum(right) <= bound:
                    out[tuple(x+y for x, y in zip(left, right))] -= l * r
        for a, value in out.items():
            coeff[a] += value / j
        power = out
    assert len(coeff) == 125
    for a, value in coeff.items():
        assert value >= 0
        if value:
            A = {i for i in V if a[i]}
            assert len(components(A, [(i, j) for i, j in graph if i in A and j in A])) == 1
    for e, edge in enumerate(edges):
        p = Q(e+1, e+2) if edge in graph else 0
        if len(graph) == 1 and edge in graph:
            assert coeff[tuple(int(i in edge) for i in V)] == u*p*(1-u*(1-p))
    z = sum(w for _, w in configurations)
    assert sum(F.values()) == z / norm
    trials = 0
    for target in subsets(V):
        if not target:
            continue
        S = set(target)
        keep = [(a, b) for a, b in F.items() if not any(a[v] for v in S)]
        fs = sum(b for a, b in keep)
        # Reweight by identifying the components hitting S in the cluster count.
        wired = [(blocks, w, w * q ** (1 - sum(bool(C & S) for C in blocks)))
                 for blocks, w in configurations]
        zw = sum(ww for _, _, ww in wired)
        assert fs / sum(F.values()) == zw / (q * z)
        for root in V:
            deriv = sum(a[root]*b for a, b in keep)
            by_poly = 1 + q * deriv / (u * fs)
            hit = [(w, ww) for blocks, w, ww in wired
                   if any(root in C and C & S for C in blocks)]
            by_graph = sum(ww for _, ww in hit) / zw
            free = sum(w for w, _ in hit) / z
            assert by_poly == by_graph <= free
            trials += 1
    return trials, len(coeff)


def sphere(faces, vertices):
    # A fixed reference orientation on all faces. Port j crosses side (j,j+1).
    incidence = defaultdict(list)
    for t, f in enumerate(faces):
        for j in range(3):
            side = tuple(sorted((f[j], f[(j+1) % 3])))
            incidence[side].append((t, j))
    assert all(len(ports) == 2 for ports in incidence.values())
    dual = {e: (a, b) for e, ((a, _), (b, _)) in incidence.items()}
    stars = range(len(faces))
    gram = defaultdict(lambda: [0, 0, 0])
    for color in product((0, 1), repeat=vertices):
        crossed = [dual[e] for e in dual if color[e[0]] != color[e[1]]]
        touched = {v for edge in crossed for v in edge}
        # Delete each circuit, separately. Keep the interior of every surviving edge,
        # including an edge between two deleted vertices.
        for loop in components(touched, crossed):
            kept = {e for e, pair in dual.items()
                    if not (pair[0] in loop and pair in crossed)}
            nodes = set(stars) - loop
            links = [(t, e) for e in kept for t in dual[e] if t in nodes]
            for part in components(nodes | kept, links):
                modes = [item for e in kept & part for item in incidence[e]]
                for (t, j), (s, k) in product(modes, repeat=2):
                    gram[t, s][(j-k) % 3] += 1
    # Equality in Z[omega], using 1 + omega + omega^2 = 0.
    n = 2 ** vertices
    for i, j in product(stars, repeat=2):
        a, b, c = gram[i, j]
        assert b == c and 4*(a-c) == (3*n if i == j else 0)
    return n, len(faces)**2


if __name__ == "__main__":
    assert __debug__
    counts = [pressure(graph, q) for graph in subsets(edges) for q in (Q(1, 3), Q(2, 3))]
    print("Site pressure on all 64 labeled simple graphs of order four, q = 1/3 and 2/3")
    print("Odds on the six possible edges in lexicographic order are 1 through 6")
    print("Formal coefficients at degrees 1 through 5 checked", sum(v for _, v in counts))
    print("Root and nonempty target comparisons checked", sum(k for k, _ in counts))
    tetra = [tuple(j for j in V if i != j)[::(-1)**i] for i in V]
    octa = [(a, 2+b, 4+c)[::(-1)**(a+b+c)] for a, b, c in product(range(2), repeat=3)]
    for name, faces, num in [("tetrahedron", tetra, 4), ("octahedron", octa, 6)]:
        colors, entries = sphere(faces, num)
        print("Circuit Gram matrix", name, "colorings", colors, "entries", entries)
    print("All finite instance checks passed")
