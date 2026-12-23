---
name: A common measure for subtree projections
does: Disjoint square estimates produce a single probability controlling every union of descendant subtrees.
use_when: Different tests overlap on a rooted tree and need a common distribution of error.
kind: multiscale
field: Banach spaces
status: proved
checked: Random thinning, the factor eight and convex separation by Codex (hand check)
source: https://hexagonmath.org/2612.05814v1 §3, Lemma 3.2, pp. 22–23
found: 2026-12-22
---

## Statement

PROVED in tree $L^s$ spaces. CHECKED finite abstraction. For a finite rooted tree let $f$ have components $f_v$ in a normed space, and $P_D f=\sum_{v\in D}f_v$ for any union of full descendant subtrees away from the root. Suppose
$\sum_i\|P_{D_i}f\|^2\le B$
for every pairwise disjoint family. There is a probability $\nu$ on vertices such that simultaneously
$$\|P_D f\|^2\le8B\nu(D).$$
In the paper $1\le s\le2$, the vertex functions depend on independent variables along the path and are centered in their last variable. Then $B=C_s\|f\|_s^2$ for finite sums, including an independent auxiliary parameter.

## Why it works

CHECKED. For a multiset of overlap at most $r\ge1$ select each index with probability $1/(2r)$. Keep each maximal component of a selected set only if no other selected set contains its root. Comparable intersecting roots force disjointness across retained indices. Survival probability is at least $1/(4r)$. Thin to equality. Conditional on selecting an index its expected retained vector is half the original. Jensen gives $\sum_i\|P_{D_i}f\|^2\le8rB$. Repeat sets for integer weights, then take real weights by continuity. Separation from the downward closure of the convex hull of vertex incidence vectors gives the probability. If $B=0$ any probability works.

PROVED input. Conditional on outside variables disjoint projections are independent and centered. Symmetrize with copies to bound every signed sum by $4\|f\|_s$. Khintchine and $s\le2$ give the square estimate.

## Limits

The distribution depends on $f$. Arbitrary overlapping blocks need not have comparable roots. The norm of a sum is essential in the Jensen step. I did not verify all ordinal index computations.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open. Apply to disjoint subtrees of a fixed gauge-invariant multiscale decomposition of a seam observable. First test the disjoint square bound with a constant independent of cutoff. If the full norm is already extensive or each probe needs a different uncontrolled normalization, stop. No independence of Wilson blocks is assumed.
