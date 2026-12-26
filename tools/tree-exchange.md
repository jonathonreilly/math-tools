---
name: Coercivity from a few exchangeable spanning trees
does: Bound the oscillation of log conductances by a centered log partition function using a sparse list of tree witnesses.
use_when: A target has a short convex decomposition and one needs to prove it is interior without enumerating facets.
kind: bound
field: Graph curvature and convex geometry
status: proved
checked: Codex checked the exchange chain and derived the weighted directed version including its constants.
source: https://arxiv.org/pdf/2612.40625#page=19 Lemmas 6.2–6.4 and Theorem 6.2, pp. 19–23
found: 2026-12-26
---

## Statement

**PROVED** on the \(m\times n\) rectangular grid, \(m,n\ge2\). Let \(a_e=3/4\) on its perimeter edges and \(1/2\) elsewhere. For any real edge weights \(u\), write
\(L(u)=\log\sum_{T\text{ spanning tree}}\exp\langle u,1_T-a\rangle\).
Then \(\max u-\min u\le8(m+n-1)L(u)\).

**CHECKED** generalization. In a finite nonempty family of subsets \(\mathcal B\) of a ground set \(E\), take \(a=\sum_k p_k1_{B_k}\) with positive weights summing to one. Define \(L\) with \(\mathcal B\) in place of trees. Draw \(f\to e\) of length \(1/p_k\) whenever \(f\in B_k,e\notin B_k,\ B_k-f+e\in\mathcal B\). If its directed diameter is \(D<\infty\), then \(\mathrm{osc}(u)\le D L(u)\).

## Why it works

Write \(H=L+\langle u,a\rangle\). Every slack \(H-\langle u,1_{B_k}\rangle\) is nonnegative and their weighted average is \(L\). The exchanged set gives \(u_e-u_f\le L/p_k\). Sum along a shortest path from the minimum to maximum.

On the grid take the two paths traversing whole columns with alternating top/bottom connectors (choose either start) and the two transposed paths. Their average is \(a\). To insert a horizontal edge while deleting a perpendicular incident edge choose a column path with connector toward that vertical neighbor. Its fundamental cycle contains the desired deletion. Interchange axes for the reverse. A chain between arbitrary edges uses at most \(m+n-1\) incident transitions. Insert a perpendicular edge between collinear neighbors to at most double that number.

## Limits

With \(A\) the unsigned incidence matrix, the target \(1-Aa/2\) is \(1/4\) at corners and zero elsewhere. Substituting \(u=u_0-A^Tf/2\) controls the factor \(f\) only modulo constants on each bipartition class. The norm comparison and exponential flow rate may depend on size. Other graph families in §6 were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed with nearest-neighbor moves at the cutoff. The diameter cost alone grows with the lattice side. A coarse exchange proof would need bounded routes, positive weights and an independent lower bound on the witness masses. Spin-foam signs obstruct the direct log-sum argument.
