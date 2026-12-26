"""Independent finite checks of selected statements. Run with python3 -I."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from math import comb, factorial, prod


def boxes():
    # Polynomial basis over F_2, modulo x^3+x+1.
    def mul(x, y):
        z = 0
        for _ in range(3):
            if y & 1:
                z ^= x
            x <<= 1
            if x & 8:
                x ^= 11
            y >>= 1
        return z

    def tr(x):
        y = mul(x, x)
        z = x ^ y ^ mul(y, y)
        assert z in (0, 1)
        return z

    inv = [0] + [next(y for y in range(8) if mul(x, y) == 1) for x in range(1, 8)]
    rows = {}
    for x, y in product(range(16), repeat=2):
        mask = 0
        for z in range(16):
            bit = tr(mul(inv[(x ^ y) & 7], (x ^ z) & 7)) ^ ((x ^ y ^ z) >> 3)
            mask |= bit << z
        rows[x, y] = mask
    count = 0
    for (x, u), (y, v) in product(combinations(range(16), 2), repeat=2):
        a, b, c, d = rows[x, y], rows[x, v], rows[u, y], rows[u, v]
        count += comb((a & b & c & d).bit_count(), 2)
        count += comb((65535 ^ (a | b | c | d)).bit_count(), 2)
    assert count == 0
    print("inverse-trace-box", comb(16, 2)**3, "boxes, monochromatic", count)


def rectangles():
    # Count pairs of rows directly. Row permutations do not affect this count.
    pair = {(x, y): comb((x & y).bit_count(), 2) + comb((31 ^ (x | y)).bit_count(), 2)
            for x, y in product(range(32), repeat=2)}
    best, seen, weighted = 101, 0, 0
    for rows in combinations_with_replacement(range(32), 5):
        best = min(best, sum(pair[i, j] for i, j in combinations(rows, 2)))
        seen += 1
        weighted += factorial(5) // prod(factorial(n) for n in Counter(rows).values())
    assert weighted == 2**25 and best >= 2
    print("parity-rectangles", seen, "row multisets covering", weighted, "5 x 5 arrays, minimum", best)


def shifts():
    # Evaluate the p-1 truncation by multiplying the original terms directly.
    # Euler numbers come from multiplying sech by the cosh power series.
    euler = [1]
    for n in range(1, 29):
        euler.append(-sum(comb(n, j) * euler[n-j] for j in range(2, n+1, 2)))
    count = 0
    primes = (5, 7, 11, 13, 17, 19, 23, 29, 31)
    for p in primes:
        mod, h = p**3, (p-1)//2
        n = comb(h, p//4)
        scale = n*n*pow(4**h, -1, mod) if p % 4 == 1 else -p*p*pow(n*n, -1, mod)
        e = p*p*euler[p-3]
        inv3, inv6 = pow(3, -1, mod), pow(6, -1, mod)
        tables = []
        for x in range(p):
            one = [1]
            for j in range(1, p):
                one.append(one[-1] * (2*j-1+p*x) * pow(2*j, -1, mod) % mod)
            tables.append(one)
        for x, y, z in product(range(p), repeat=3):
            actual = sum(a*b*c for a, b, c in zip(tables[x], tables[y], tables[z])) % mod
            l, q, r = x+y+z, x*x+y*y+z*z, x*y+y*z+z*x
            claim = (1 + inv6*e*(2*q+r-3)) if p % 4 == 1 else (1+4*l*inv3+r)
            assert actual == scale*claim % mod, (p, x, y, z)
            count += 1
    print("parity-interpolation", count, "ordered triples across", len(primes), "primes from 5 through 31")


def partitions(n, cap):
    if n == 0:
        yield ()
    for k in range(min(n, cap), 0, -1):
        for t in partitions(n-k, k):
            yield (k,) + t


def cycles(states, step):
    used = set()
    for x in states:
        order = {}
        while x not in used:
            used.add(x)
            order[x] = len(order)
            x = step(x)
        if x in order:
            yield list(order)[order[x]:]


def solitaire():
    total = states = 0
    for d in range(4):
        def full(s):
            cut = s[0]-d
            parts = [v - int(v >= cut) for v in s]
            parts.append(sum(v >= cut for v in s))
            return tuple(sorted((v for v in parts if v), reverse=True))

        def core(s):
            k = tuple(v-1 for v in s if v > 2)
            if not k:
                return (d+1,) if d else ()
            v = (d+k[0],) + k
            while v[0] > d+1:
                v = tuple(a for a in full(v) if a > 1)
            return v

        small = [s[::-1] for length in range(d+3)
                 for s in combinations_with_replacement(range(2, d+2), length)]
        graph = list(cycles(small, core))
        start = (d+1)*(d+2)+2*d
        for n in range(start, start+3):
            space = list(partitions(n, n))
            expected = sorted(n*len(c) - sum(map(sum, c)) for c in graph)
            actual = sorted(map(len, cycles(space, full)))
            assert actual == expected, (n, d, expected, actual)
            total += 1
            states += len(space)
    print("inert-singletons", total, "full graphs,", states, "states, same cycle length multisets for d = 0 to 3 at cutoff to cutoff + 2")


def defects():
    # Incidence directly from plaquette boundaries, with no cube counting.
    sites = list(product(range(3), repeat=4))
    link = {(x, j): 0 for x in sites for j in range(4)}

    def plus(x, i):
        return tuple((a+(j == i)) % 3 for j, a in enumerate(x))

    for p, (x, (i, j)) in enumerate(product(sites, combinations(range(4), 2))):
        for key in ((x, i), (plus(x, i), j), (plus(x, j), i), (x, j)):
            link[key] ^= 1 << p
    assert {s.bit_count() for s in link.values()} == {6}
    pairs = Counter((s ^ t).bit_count() for s, t in combinations(link.values(), 2))
    assert min(pairs) >= 6 and not any(x % 2 for x in pairs)
    print("odd-gibbs-flips 3^4 torus,", len(link), "single edges with support 6, pair supports and counts", sorted(pairs.items()))


for example in (boxes, rectangles, shifts, solitaire, defects):
    example()
