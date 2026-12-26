"""Independent finite check by exhaustive Hamming minimization, with integer counts."""
from itertools import combinations_with_replacement, product

D = 4
alphabet = range(1 << D)
bits = [tuple((m >> j) & 1 for j in range(D)) for m in alphabet]
sizes = [sum(v) for v in bits]


def columns(rows):
    return tuple(map(sum, zip(*(bits[i] for i in rows))))


def packed(rows):
    return sum(v << (D * i) for i, v in enumerate(rows))


def distance(a, b):
    return sum(abs(x-y) for x, y in zip(a, b))


def check(n):
    # N can be sorted by permuting the equally likely input atoms.
    # Target means b have denominator n and lie in [0,1]^D.
    # All costs and discrepancies below are multiplied by n.
    checked = tight_t = tight_i = tight_both = 0
    for totals in combinations_with_replacement(range(D+1), n):
        if totals[-1] > totals[0] + 1:
            continue
        possible = {v: [] for v in product(range(n+1), repeat=D)
                    if sum(v) == sum(totals)}
        choices = [[m for m in alphabet if sizes[m] == k] for k in totals]
        for new in product(*choices):
            possible[columns(new)].append(packed(new))
        assert all(possible.values()), totals
        for old in product(alphabet, repeat=n):
            old_means = columns(old)
            code = packed(old)
            mismatch = distance(totals, tuple(sizes[x] for x in old))
            for target, outputs in possible.items():
                change = distance(old_means, target)
                least = min((code ^ out).bit_count() for out in outputs)
                budget = 2 * change + mismatch
                if least > budget:
                    raise AssertionError((n, old, totals, target, least, budget))
                checked += 1
                if least == budget:
                    tight_t += int(change > 0 and mismatch == 0)
                    tight_i += int(mismatch > 0 and change == 0)
                    tight_both += int(change > 0 and mismatch > 0)
    print(f"atoms={n} dimension={D} cases={checked} violations=0 "
          f"tight_T_only={tight_t} tight_I_only={tight_i} tight_both={tight_both}")
    return checked


if __name__ == "__main__":
    print("Boolean old rows, adjacent prescribed totals, integer target column sums")
    print("Total cases", sum(check(n) for n in (2, 3)))
