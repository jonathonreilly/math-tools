---
name: Filling labelled weighing matrices with two widths
does: Combine a small dyadic width and an odd-factor width to realize almost every target order through prime divisors.
use_when: A construction has exceptional cofactors and the sum of usable prime reciprocals stays bounded at each fixed scale.
kind: construction
field: Combinatorial design theory
status: proved
checked: CHECKED by hand the congruence, label count, and order of the two limits.
source: https://hexagonmath.org/2612.09468v1 §§1,6 pp. 1–2,9 and https://hexagonmath.org/2612.09452v1 §3 pp. 15–16
found: 2026-12-29
---

## Statement

PROVED, isolating the sufficient inputs of §6. Let \(R(t,b)\) mean a square \(tb\)-by-\(tb\) matrix over \(0,\pm1\) with Gram \(tI\), columns partitioned into \(t\) labels with one nonzero of each label per row. Write \(H(j)\) for a real Hadamard order. For each small fixed \(0<\theta<1/100\), suppose that for large \(x\) there are odd primes \(x^{3\theta}\le r\le x^{1/10}\) with \(H(4r)\) and reciprocal sum \(S\to S_\theta>0\), where \(S_\theta\to\infty\) as \(\theta\downarrow0\). Call odd \(n\le x\) good if \(R(4n,4d)\) and \(R(4n,b)\) hold for some odd \(d\) and power of two \(b\) with \(db\le x^{3\theta}\). Suppose uniformly in these primes only \(o_\theta(x/r)\) odd \(n\le x/r\) are bad. Then all but \(o(x)\) odd \(m\le x\) satisfy \(H(16m)\).

## Why it works

CHECKED. For \(m=rn\) with good \(n\), solve \(4di=4r\bmod b\) with \(0\le i<b\), since \(\gcd(4d,b)\mid4\). Then \(4r-4di\ge0\). Add widths by direct sum with the same labels. Each label has \(4r\) columns by squared column norms. Multiplying each class by its Hadamard matrix fills every row with signs and scales its Gram by \(4r\). For uniform odd \(m\le x\), the count of eligible prime divisors has mean \(S+o(1)\) and variance at most \(S+o(1)\) by pair counting. Rounding costs \(O(x^{1/5}/x)\). Bad pairs total \(o_\theta(xS)\). Chebyshev at \(S/2\) leaves at most \(4/S_\theta\) limiting exceptional proportion. Now decrease \(\theta\).

## Limits

Requires uniform cofactor control over the whole prime range. Density one need not pass to shifted primes. The analytic supply of widths and primes was not independently checked.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Direct sums of widths have no known counterpart for interacting torus sizes.
- Hadamard conjecture (2026-12-29) — PROVED as an almost-all step, leaving exceptional orders untreated.
