---
name: Charging a path's partition loss to the first revisit
does: Control average deletion costs at each length even when the comparison walk is only substochastic.
use_when: Deleting a path excludes cycles and a per-site bound grows with its length.
kind: comparison
field: Ferromagnetic Ising models
status: proved
checked: CHECKED by Codex (identifying disjoint first-return events and checking the operator Jensen bound).
source: https://hexagonmath.org/2612.07485v1 From the first zero to the covariance matrix, path loss lemma and static proposition
found: 2026-12-27
---

## Statement

PROVED. Let a finite loopless multigraph carry nonnegative symmetric edge weights $t_e=\tanh J_e<1$. On oriented edges assume $1\le r_e\le A$, $A\ge1$, $\sum_{f:e\leadsto f}t_f r_f\le r_e$ for nonreversing continuations, and $\sum_{f:\mathrm{tail}(f)=i}t_f r_f\le A$. Let $W(H)$ sum edge products over even subgraphs including the empty one. For vertex-simple paths starting at $i$ of length $l\ge0$, put $w=\prod t_e$, $D=\log[W(G)/W(G-V(\gamma))]$. Then
$$\sum_\gamma w\le A,\qquad \sum_\gamma w D\le A^2/2.$$
If $S_{ij}$ sums $w$ over simple paths including length zero, and $C$ is zero-field Ising covariance, then $\|C\|_{2\to2}\asymp_A\|S\|_{2\to2}$.

## Why it works

PROVED. Start with probabilities $t_fr_f/A$, continue with $t_fr_f/r_e$, killing on missing mass or the first revisit. At visit $j$, delete earlier vertices. The cost of deleting the current vertex is at most the sum $U_j$ of simple cycle weights through it in this residual graph. Remove edge-disjoint such cycles from each even subgraph and bound its generating function by the unrestricted product of $1+w$.

CHECKED. Each orientation of a cycle can be followed with conditional probability at least $w/A$ by cancellation of the $r$ factors. Each such event identifies the **first** visit of the first revisited vertex. Hence these events across all times and cycles are disjoint, even for parallel edges. Thus $\mathbb E\sum U_j\le A/2$. Prefix probability is at least $w/A$, giving the second inequality.

In the even-subgraph expansion, $\sum w e^{-D}\le C_{ij}\le S_{ij}$ by adjoining a vertex-disjoint remainder or removing a simple path. For a nonnegative unit Perron vector of $S$ with value $s$, path splitting gives $\sum_l(l+1)S_l\le S^2$ entrywise. At least $s/2$ of its quadratic mass has $l+1\le2s$. On those lengths the total weighted loss is at most $sA^2$ by symmetry and row sums. Jensen retains at least $(s/2)e^{-2A^2}$.

## Limits

Substochasticity is a substantive hypothesis. A signed sum, shared cycle multiplicities or a revisit that fails to identify its origin can destroy the payment. The Lee–Yang continuation and mixing claims were not independently verified.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, worth testing only on blocked supports. Seek a positive exploration whose first return marks the previously exposed face unambiguously. With $b$ equal continuations of weight $t$ on a recurrent regular component, summing the inequalities forces $bt\le1$. Reject a raw absolute expansion there. Test recoupling signs and branching before estimating deletion costs. No Wilson comparison obtained.
