---
name: Endpoint cancellation for segment characters
does: Reduce a necessary extension test to equality of two small multisets with one movable adjacent pair per segment.
use_when: Tensor characters consist of long intervals with one sign change per factor.
kind: algebraic
field: Quantum affine representation theory
status: proved
checked: Codex by hand, injectivity and both endpoint shifts
source: https://arxiv.org/pdf/2612.40695v1, §4.1, eqs. (4)–(5), Lemmas 4.2–4.3, pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. In the paper's finite-dimensional type 1 category for quantum affine sl₂ over the complex numbers, q nonzero and not a root of unity, restrict to one spectral coset scaled to even powers of q. Write W,U as tensor products of evaluation segments [a,b] with even a≤b (points q^a,q^(a+2),…,q^b). For each product P form E(P) by collecting a,b+4 from every factor. Form T(P) by choosing t=a,a+2,…,b+2 separately per factor and collecting t,t+2. Use multiset sums.

If Ext¹(W,U) is nonzero, choices exist with
$$E(W)+T(U)+D_-=T(W)+E(U)+D_+.$$
Either both D are empty, or (D₋,D₊) are the singleton pair (h+3,h−1) or its reversal for an odd h.

## Why it works

CITED. Lemma 4.2 forces some ratio of weight monomials to equal 1 or (Y_{h−1}Y_{h+1})^{±1}. CHECKED. Send Y_j to ξ_j/ξ_{j+2}. The first nonzero exponent of any finite exponent sequence survives. The segment has positive factors from a to t−2 and inverse factors from t+2 to b+2, in steps of two. Their image is ξ_a ξ_{b+4}/(ξ_t ξ_{t+2}), including both empty-product endpoints. The root maps to ξ_{h−1}/ξ_{h+3}. Clear denominators to obtain exactly the stated test.

## Limits

This rules out extensions. Passing gives only a character witness. Multiplicities matter. I did not verify the cited criterion, the 50 residual families in §4, or the external Lean development.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Wilson SU(2) labels have fusion multiplicities across a network and lack these spectral strings. A character test alone gives no numerical contraction. Untested.
