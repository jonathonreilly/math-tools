---
name: Converting a packing optimum to a common-rank optimum
does: Encode the maximum normalized sum of unequal ranks as a minimum dimension per common rank.
use_when: Cross-layer sharing of an auxiliary space makes separate dimension estimates too expensive.
kind: construction
field: Graph parameters and linear algebra
status: proved
checked: Codex checked the two-sided block deletion and both attainability implications.
source: https://hexagonmath.org/2612.09425v1 §4 layer formula, lines 542–705. Also https://hexagonmath.org/2612.09426v1 §8 layer construction
found: 2026-12-29
---

## Statement

**PROVED.** Over any field assign each vertex of a finite simple graph H an idempotent on the same positive finite-dimensional space, with both products zero along edges. Let s be the supremum of the sum of ranks divided by dimension. Let u minimize in the infimum sense dimension divided by rank when all ranks equal the same positive integer. For \(L\ge n=|V(H)|\ge1\), add L clique anchors and L copies of H. Join position (i,l) to all anchors except l, and across copies join positions exactly when the first indices differ. For this new graph J,
\[
 u(J)=L+n-s(H).
\]
Attainment on either side implies attainment on the other. This also holds separately for orthogonal projections over the reals or complex numbers.

## Why it works

Pack H in dimension m with ranks \(r_i\). Use one copy per anchor plus one space of dimension \(m-r_i\) per i shared by that vertex across layers. This attains the corresponding cost.

**CHECKED.** Conversely split off the L anchors of rank m and call the leftover dimension f. Factor each position idempotent as \(U_a V_a\) with \(V_a U_a=I_m\). The through-leftover matrix \(M_{ab}=V_a^F U_b^F\) has rank ≤ f and vanishes when both indices differ. Whenever a nonzero subspace of its row span lives on inputs of one first index, cut the corresponding L input blocks by the annihilators of its restrictions. Cost ≤ L times the rank drop. At terminal rank r deleting any one first index from the inputs is injective on the row span. For fixed first index the corresponding row groups now have disjoint supports by layer after this deletion. Cut their tests to kill them at cost ≤ r per first index. Total loss ≤ \(L(f-r)+nr\le Lf\).

The residual pairing in each anchor has rank ≥ m minus the two local losses. Choose dual subpairs there. Some layer retains ≥ nm−f. For orthogonal projections instead project to the leftover space and sum dimensions along each residue of l−i modulo L. These are orthogonal within a residue. Intersect with the anchor to retain the complementary dimensions.

## Limits

Deleting inputs alone can cost n+L−1 even for one rank-one row. The algebraic proof needs both edge products zero. The subsequent graph penalties and program encoding were not independently verified.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. A codimension loss allows exceptional unit vectors, which a uniform spectral estimate must also control.
