---
name: Encoding three consecutive link loads by a private triangle
does: Reduce prescribed bundle loads to local capacitated colorings and independent binary margin tests.
use_when: Pieces meet along a tree of parallel-edge bundles with load variation at most two.
kind: local-to-global
field: Graph decomposition
status: proved
checked: CHECKED by hand, all three triangle states, row marginals and tree coupling
source: https://arxiv.org/pdf/2612.35796v1 Theorem 2 and Claims 1.2–1.3, pp. 3–4 and 6–8
found: 2026-12-26
---

## Statement

PROVED ([Claim 1.3](https://arxiv.org/pdf/2612.35796v1#page=7)). A tree indexes disjoint finite loopless multigraphs. Each tree edge connects one vertex of each incident piece by a bundle of distinct edges. Ports may repeat. Vertices have integral capacities \(f\ge0\), edges have integral demands \(0\le w_a\le k,\ k\ge2\). A coloring is \(k\) edge subsets with degrees at most \(f\), each edge used in \(w_a\) subsets. A fractional coloring is a random such bounded-degree subset with inclusion probabilities \(w_a/k\).

For each bundle prescribe an unordered list \(t_1,\ldots,t_k\) of nonnegative loads summing to its demand, minimum \(j\), with \(c\) entries \(j+1\), \(b\) entries \(j+2\) and all others \(j\). Require these loads across colors, or their empirical distribution for the fractional case. Global feasibility is equivalent in each model to both tests below.

1. For every subset \(I\) of each bundle, \(w(I)\le\sum_p\min(|I|,t_p)\).
2. Delete bundles. At each end subtract \(j\) from its port capacity, cumulatively, rejecting negatives. Add two fresh vertices \(A,B\) of capacity one and unit-demand parallel edges on \(vA,AB,Bv\) in respective counts \(b+c,k-b-c,b\). Each augmented piece must be feasible in the same model.

## Why it works

CHECKED. Total demand at \(A\) forces saturation, even almost surely. The possible patterns are \(AB\), \(vA\), \(vA+Bv\). The reverse encoding chooses parallel copies uniformly or bijectively. CITED integral flow gives a binary matrix with row sums \(t_p\) and column sums \(w_a\) from the first test. Conditional label probabilities in any fractional solution give a fractional matrix with these margins. Root the tree. Permute each child's colors to match the incoming load, or sample its entire configuration conditional on that load. This preserves its law and correlations among children. Choose a uniform matrix row of the specified load, hence each row with unconditional probability \(1/k\).

## Limits

A cycle creates a second synchronization constraint. Fixed named colors or loads spanning four values do not fit this reduction. I did not check the entire parity-polytope description.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed for independent gluing at Wilson cuts. A loop imposes consistency around the cycle. Even matching all one-edge marginals does not fix a joint holonomy.
