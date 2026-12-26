---
name: Signed pair choices on a laminar forest
does: Replace a signed sum over endpoints and repeated labels by one matching and a product of integer capacities.
use_when: Each selected pair has two placements of opposite sign with nested or disjoint eligibility intervals.
kind: counting
field: Combinatorial representation theory
status: proved
checked: CHECKED by Codex by summing placements first and counting distinguished copies inside out.
source: https://arxiv.org/pdf/2612.41041v1 — §4, Lemma 4.1, Theorem 4.2, Corollary 4.3
found: 2026-12-26
---

## Statement

PROVED in the cap diagram setting. CHECKED abstraction. Remove all owners forced by prescribed singletons in a finite forest, returning zero on a missing or repeated owner. Sum over perfect matchings of the induced forest. On each matched edge $d$ choose left or right independently, allowed respectively for a label $s\le l_d$ or $s\le r_d$, with $l_d<r_d$. Each left choice reverses a common all-right sign $\epsilon$. Use exactly $q_a$ indistinguishable copies of each label $s_a$, total equal to half the remaining vertex count. Assume the intervals $I_d=(l_d,r_d]$ on the matching are distinct and laminar.

If no matching exists the sum is zero. Otherwise it equals
$$
\epsilon\frac{\prod_d w_d}{\prod_a q_a!},\qquad
w_d=\sum_{a:s_a\in I_d}q_a-\#\{e:I_e\subsetneq I_d\},
$$
provided all $w_d>0$. Otherwise it vanishes. The empty matching contributes the empty product.

## Why it works

There is at most one perfect matching because the symmetric difference of two would contain a cycle. For a fixed labeling, sum the two signs to get $\mathbf1_{s\le r_d}-\mathbf1_{s\le l_d}=\mathbf1_{s\in I_d}$. Distinguish all copies and process proper subintervals first. Each earlier interval either used one eligible copy or was disjoint. Thus exactly $w_d$ choices remain, regardless of prior choices. Forget the copy numbers at the end.

In the source, adjacent occupied positions have parent and child owners. Their two possible pair placements shift exponent sum by twice an odd integer, giving the sign reversal. Surviving labels constrain where a string can start, making a formerly infinite inversion finite.

## Limits

Crossing intervals make the count history dependent. Endpoints are asymmetric. Two intervals sharing the same set also need an ordering convention. The earlier character and denominator identities were not independently checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. Wilson surface pairings need not have unique matching or laminar intervals. A crossing pair of eligible ranges invalidates the product rule.
