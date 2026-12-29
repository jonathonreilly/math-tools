---
name: Opposite-edge test for normal surface obstructions
does: Detect a non-link normal component of nonnegative Euler characteristic by finitely many linear programs.
use_when: Local disk compatibility is disjunctive and summability depends on the zero-cost directions.
kind: computation-to-proof
field: Normal surfaces and quantum topology
status: proved
checked: CHECKED by Codex by reconstructing the disks and counting cells. Index valuation lemmas were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/3d-index-invariance.html §§2, 3 (AA 2.2), 5 (AA 2.7–2.10)
found: 2026-12-28
---

## Statement

**CITED** (§5, background AA 2.10, used in **PROVED** Theorem A). Take a finite oriented ideal triangulation of a compact connected 3-manifold with nonempty torus boundary. All face pairings reverse orientation and all vertex links are tori. Use one integer \(k_e\) per global edge. For each tetrahedron \(t\), let \(s_{tj}\) sum the two local edge weights in opposite pair \(j=1,2,3\), counting repetitions. There is a connected closed embedded normal surface with \(\chi\ge0\) other than a vertex link iff for some choice of a pair \(Q_t\) at each tetrahedron there are integers \(k_e,c_t\) satisfying
\[
s_{tj}=c_t\ (j\ne Q_t),\quad d_t=s_{tQ_t}-c_t\ge0,\quad
\sum_t d_t>0,\qquad 2\sum_e k_e\le\sum_t c_t.
\]
Normal means assembled from vertex-cutting triangles and quadrilaterals avoiding an opposite pair, with disjoint disks and matching arcs. **CHECKED**. Solve over the rationals with \(\sum d_t=1\), then clear denominators. Homogeneity gives the converse.

## Why it works

**CHECKED**. Set \(k_e\) to minus the intersection count. With \(n_t\) triangles and \(p_t\) quadrilaterals avoiding \(Q_t\), the three sums are \(-n_t,-n_t-2p_t,-n_t-2p_t\) in that order. Counting surface vertices on global edges, arcs in pairs, and disks gives \(2\chi=-2\sum k+\sum c\).

Conversely scale until \(d_t/2\) is integral. Prescribe \(p_t=d_t/2\) quads and subtract their contributions from the six counts \(-k_e\). The residuals \(b_{ij}\) have identical opposite sums, so \(b_{ij}=x_i+x_j\) with \(2x_i=b_{ij}+b_{ih}-b_{jh}\) for distinct vertices \(i,j,h\). Double again and add a common large integer to all triangle counts \(x_i\). This adds the same amount twice to every edge count and preserves the Euler expression since edges and tetrahedra are equinumerous. Face arc counts are determined by the three edge counts by the same half-sum rule. Glue arcs in order. Triangle-only components are torus links, so at least one component with a quad has nonnegative Euler characteristic.

## Limits

There can be \(3^{\#t}\) choices. Dropping the strict test admits pure links. **CITED**. The source ties absence of this obstruction to degree-wise finiteness of its Laurent sums for every charge. This requires its basic-edge normalization and tetrahedron valuations. There is no analytic decay rate here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Test a proposed spin expansion for a cost-free ray after division by redundant labels. Discard the analogy if local intertwiners admit several simultaneous channels without a finite linear sector decomposition. No established Wilson application.
