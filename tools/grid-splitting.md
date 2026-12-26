---
name: Rational splitting by a grid product
does: Force all factors over the rationals to be linear from sufficiently much modular splitting.
use_when: Good primes vary with the cutoff and only a weighted sum survives.
kind: rigidity
field: Arithmetic combinatorics
status: proved
checked: CHECKED by Codex by comparing both logarithmic bounds and the common-root multiplicity
source: https://hexagonmath.org/2612.08363v1 · §5, rational splitting argument, after the falling factorial reduction
found: 2026-12-26
---

## Statement

PROVED in the paper with weight $\ge\log n-O(1)$. CHECKED sharper version of the same argument. Let $H\in\mathbb Z[T]$ be nonzero. For unbounded square $n=h^2$ let $S_n$ consist of primes up to n at which H has full degree and splits over $\mathbb F_p$. If $\sum_{p\in S_n}(\log p)/p-\tfrac12\log n$ is unbounded above, H splits over $\mathbb Q$. Subsets of those primes suffice.

## Why it works

For an irreducible factor g of degree $d>1$, discard finitely many bad primes so it has d distinct roots at each retained p. Multiply the absolute homogeneous values $|b^d g(a/b)|$ over differences of ordered distinct points in an h by h integer grid, interpreting $b=0$ by the leading term. For an integral primitive g this is a positive integer Z with $\log Z\le dn^2\log h+O_g(n^2)$.

CHECKED. For each root r, equal $x-ry\bmod p$ gives at least $n^2/p-n$ pairs by Cauchy–Schwarz. Two hits imply both differences divisible by p, paying for all d hits by homogeneity. Thus $\log Z\ge dn^2\sum(\log p)/p-O_g(n^2)$ by the CITED Chebyshev bound $\sum_{p\le n}\log p=O(n)$. Compare using $\log h=\tfrac12\log n$.

## Limits

At half weight with bounded excess the argument gives no contradiction. The source obtains the large weight from a separate denominator argument across primes. I did not verify the full recurrence construction or its formalization.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No evident use for real Wilson weights. A fixed integer polynomial with many split reductions is essential.
