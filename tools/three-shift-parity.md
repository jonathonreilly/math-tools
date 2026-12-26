---
name: Three disjoint parity supports force rationality
does: Convert two square tests and three lower bounds for odd valuations into invariance under all conjugations.
use_when: A single difference of conjugates vanishes on several disjoint sets of primes.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex by hand, the character extension, parity vectors and height contradiction
source: https://hexagonmath.org/2612.08156v1 §3 rigidity lemma, nonrational case
found: 2026-12-26
---

## Statement

PROVED with explicit height premises. Let $L$ be a totally real multiquadratic extension of $\mathbb Q$, possibly infinite, $t\in L,\ K=\mathbb Q(t),\ H=h(t)$. Put $D_i=t^{101}+a_i,\ (a_1,a_2,a_3)=(1,4,9)$. Assume all three are nonzero and $D_1D_2,D_1D_3$ are squares in $L$. Let $R_i$ sum $\log N v/[K:\mathbb Q]$ over finite places of $K$ away from 30 at which $D_i$ has positive odd valuation. If
$$
 \sum_i R_i>202H+\log2,
$$
then $t\in\mathbb Q$.

## Why it works

CHECKED. In a finite multiquadratic layer, the sign character of a square root over $K$ extends to the full binary Galois group. Dividing by the square root of a rational number with that character shows each product is in $\mathbb Q^\times K^{\times2}$. Its parity is thus constant over each rational prime. The two parities are zero at poles. Elsewhere away from 30 the shifts differ by units and the three odd supports have distinct patterns $11,10,01$. Each support is therefore invariant. For any conjugation moving $t$, $t^{101}-(\sigma t)^{101}$ is nonzero by reality and vanishes on their disjoint union. The product formula bounds their total by the displayed threshold.

## Limits

The paper’s production of $R_i>82H$ for a new high layer uses an assumed fixed-degree abc estimate. I have not checked that input or the rational-argument classification. This conditional use does not affect the elementary implication above.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. This requires arithmetic parity and a product formula across primes.
