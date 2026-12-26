"""Compare closed-path counts with the transfer formula without floating point."""
from fractions import Fraction
from itertools import product
from math import isqrt, prod

T = ((3, 1, 2), (1, 4, 1), (2, 1, 5))
states = range(len(T))
pairs = list(product(states, repeat=2))


def circles(t):
    counts = dict.fromkeys(pairs, 0)
    for path in product(states, repeat=t):
        counts[path[0], path[t // 2]] += prod(T[path[j-1]][path[j]] for j in range(t))
    return counts


def multiply(A, B):
    return tuple(tuple(sum(A[i][k] * B[k][j] for k in states)
                       for j in states) for i in states)


def trace(A):
    return sum(A[i][i] for i in states)


def root(n):
    r = isqrt(n)
    assert r*r == n
    return r


C = {t: circles(t) for t in (2, 4, 6)}
Z = {t: sum(c.values()) for t, c in C.items()}
overlap = sum(root(C[2][xy]*C[6][xy]) for xy in pairs)
affinity2 = Fraction(overlap**2, Z[2]*Z[6])
ratio = {xy: Fraction(root(C[6][xy]), root(C[2][xy])) for xy in pairs}
law = {xy: Fraction(C[2][xy], Z[2]) for xy in pairs}
mean = sum(law[xy]*ratio[xy] for xy in pairs)
cv2 = sum(law[xy]*(ratio[xy]-mean)**2 for xy in pairs) / mean**2
B = multiply(T, T)
M = multiply(B, B)
P = multiply(M, B)
assert (trace(B), trace(M), trace(P)) == (Z[2], Z[4], Z[6])
assert overlap == Z[4]
R = Fraction(trace(B)*trace(P), trace(M)**2) - 1
assert R == 1/affinity2 - 1 == cv2
print("T =", T)
print("Closed-path partition sums", Z)
print("Opposite-slice overlap numerator", overlap)
print("Squared affinity", affinity2)
print("Trace cost = inverse squared affinity minus one = relative variance =", R)
print("PASS")

