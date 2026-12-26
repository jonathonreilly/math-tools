---
name: Conditional path dispersion after pruning
does: Preserve label probability bounds on a subgraph by tracking the number of continuations at each vertex.
use_when: You can estimate local branching before a selection, but the selected paths might favor one rare history.
kind: counting
field: Fourier restriction and probability
status: proved
checked: Codex checked the incidence count and the induction with killing, including merging histories.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §7, linear conditional time profile [TeX lines 512–625](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/06-extremal.tex#L512-L625)
found: 2026-12-22
---

## Statement

PROVED (finite counting step). Take a finite directed graph with levels $0,\ldots,J$, edges going one level forward. Count all complete paths from allowed roots to allowed leaves, and all such paths in a subgraph, with positive totals $H,L$ respectively. Write $D_H(v),D_L(v)$ for the two counts of continuations at $v$, including the empty continuation at a leaf. Label each step. Under uniform counting in the subgraph, stop at the first vertex with $D_L(v)<\epsilon D_H(v)$, $0<\epsilon\le1$. Then
$$
 \Pr(\text{stop})\le (J+1)\epsilon H/L.
$$
For each surviving parent $v$ at level $j$, suppose that the sum of $D_L(b)$ over subgraph edges $v\to b$ of any one next label is at most $\alpha_j D_H(v)$. For any root of positive subgraph mass, the conditional probability of a specified prefix of $k$ labels **and survival to the end** is at most
$$
 \prod_{j<k}\min(1,\alpha_j/\epsilon).
$$
One may discard roots with survival probability below half at cost at most twice the stopping probability in original subgraph units. On each other root, conditioning on survival now costs at most a factor two for every prefix.

## Why it works

CHECKED. For prefix counts $P_L,P_H$, the number lost to bad vertices on one level is bounded by
$$
 \sum_{\rm bad} P_L(v)D_L(v)\le\epsilon\sum_v P_H(v)D_H(v)=\epsilon H.
$$
For a complete surviving **vertex** history the next label probability is the continuation sum divided by $D_L(v)$. Average over all histories with the prescribed labels. Kill again, iterate, and only at the end intersect with survival at later steps. No extra factor counts the histories that merged. The last deletion uses the average conditional failure probability.

## Limits

A selected set of paths must allow concatenation at every vertex. Otherwise enlarge the state to remember the needed past. Even a single selected diagonal in a complete two-stage product may have full edge projections but deterministic second choice. If $L/H$ is tiny, the resulting bound can be vacuous. This says nothing about cancellations of signed coefficients. In the source only the auxiliary counting law is selected. I did not verify all its graph regularization estimates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for a positive transfer representation. Check whether histories genuinely concatenate after projection to a block state and whether the loss per stage is summable. Stopping probability alone does not control a squared density.
- Directed polymers — ARGUED, untested. For positive path weights factoring over edges the same two sums use weighted continuations. Test whether disorder leaves a useful ratio $L/H$.
