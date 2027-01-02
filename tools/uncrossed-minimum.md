---
name: Isolating a leading term by strict uncrossing
does: Find a coordinate slice with a unique minimum even if the full valuation minimum is tied.
use_when: A multilinear expression has separable valuations plus a strictly concave penalty on the index sum. Several terms tie for the minimum.
kind: algebraic
field: Multilinear algebra
status: proved
checked: Exchange gap, isolation and slice condition by Codex (hand check)
source: https://hexagonmath.org/2612.09510v1 §4, exclusion of other singular triples, minimizer lemma
found: 2026-12-29
---

## Statement

PROVED. Let $S\ne\varnothing$ be a finite subset of $\mathbb Z^n$, $n>0$, closed under coordinatewise minimum and maximum. Given integer costs $c_i$ and $D>0$ an integer, minimize
$$f(u)=\sum_i c_i(u_i)-D\left(\sum_i u_i\right)^2.$$
All minimizers form a chain. One of them has a coordinate value unique among minimizers in that coordinate. CHECKED the proof also works for real costs and real $D>0$.

## Why it works

CHECKED. For incomparable $u,v$ set $p=\sum_i(u_i-v_i)_+$ and $q=\sum_i(v_i-u_i)_+$. Replacing the pair by meet and join saves $2Dpq>0$, since the separable costs cancel. Order the minimizing chain by coordinate sum. Between the first and second some coordinate increases, so fixing its first value isolates the first term. For one minimizer use any coordinate.

PROVED use. Assign alternating tensor coefficients valuations $\Lambda-(i+j+k)^2$ on distinct indices, $\Lambda=(3r-3)^2$ for indices $0,\ldots,r-1$. Disjoint low-valuation supports make their Cartesian product admissible. A single leading term in a slice precludes zero contraction over a valued field if the other contributions have strictly higher valuation.

## Limits

For two incomparable singleton-support choices without their meet and join the assertion about a chain fails. Outside terms must be priced separately. The argument here does not verify the full complexity reduction or its formalization.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use seen. A real asymptotic expansion needs control of the sum of all subleading terms. Fusion admissibility can also fail meet closure.
