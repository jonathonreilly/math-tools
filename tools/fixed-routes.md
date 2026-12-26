---
name: Coupled paths with fixed endpoint marginals
does: Localize the error of a circulation decomposition after deletions to the endpoints of newly added edges.
use_when: Neighboring paths can be coupled cheaply, but no single random routing works well on every edge.
kind: local-to-global
field: Graph algorithms
status: proved
checked: CHECKED here by signed incidence, suffix cancellation and the projection of deleted coordinates. No dynamic complexity audit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-Linear-Time-Maximum-Cardinality-Matching-in-Sparse-General-Graphs-September-24-2026/main.pdf §7 Fixed marginals and the clipped decomposition, upward route laws and frozen decomposition with holes
found: 2026-12-22
---

## Statement

PROVED · The following is the signed identity in the paper's routing construction. In a finite graph orient the old edges, give them lengths \(\ell_e>0\), delete some and add new ones. Take a real circulation \(\Delta_s+\Delta_n\) on the resulting graph, with \(s,n\) denoting surviving and new coordinates. Extend \(\Delta_s\) by zero on deleted edges. For each vertex \(v\) fix a finite law of paths \(P_v\) from \(v\) to a common terminal in its old component, using old edges or tagged copies in an auxiliary graph. Use a linear projection \(\pi\) that sums signed copies onto the old edges and sends dummy links to zero. Original edges are included with identity projection.

For each survivor \(e=vw\) suppose there is a coupling, allowed to depend on \(e\), of the prescribed two path laws. Require expected total length of the walk \(e+P_w-P_v\) after common suffix cancellation at most \(A\ell_e\). Let \(z=\sum_v(\operatorname{in}_s(v)-\operatorname{out}_s(v))\,\mathbb E P_v\) in signed path coordinates, and take \(D\) to erase every copy of a deleted edge. Then
\[
 \Delta_s=\sum_{e=vw}\Delta_s(e)\,\mathbb E_e\pi D(e+P_w-P_v)-\pi Dz .
\]
Only endpoints of new edges contribute to \(z\). The total absolute-coefficient weighted walk length and the length norm of \(z\) are each at most \(A\sum_e\ell_e|\Delta_s(e)|\). Any further decomposition of each sampled walk into signed cycles of no greater total length inherits the same budget when the projected identity is preserved.

## Why it works

CHECKED · Collect the path terms **before** deleting coordinates. Every appearance of \(v\) gives exactly the same expectation. Its coefficient is minus the imbalance of the new edges by conservation. Cancellation of opposite traversals of a common suffix preserves the signed vector. Apply the triangle inequality to the remaining arms. Finally delete all copies together so projection commutes with restriction.

PROVED · A way to obtain the laws uses layers of padded covers of an undirected metric graph with minimum length one. At scale \(R_j=b^j\) let each vertex belong to at most \(k\) cells and have some cell containing its radius-\(R_j\) ball. The center is reachable in the cell's tree from every member at cost at most \(\Gamma R_j\), \(\Gamma\ge1,\ b>2\Gamma\). End at a layer \(r\) with \(R_r/2\) exceeding all component diameters. Independently at each layer choose the next cell with weights
\[
 [\min(R_j,\operatorname{dist}(v,C^c))-R_j/2]_+,
\]
always evaluated at the **origin**. Route from the previous center to the new one. The previous center lies inside every eligible cell. The top choice can be coupled identically within the component. One may add a common terminal with a dummy link after that choice.

CHECKED · The normalizer is at least \(R_j/2\). At most \(2k\) one-Lipschitz weights change between neighbors, so maximal coupling fails with probability at most \(4k\ell_e/R_j\). Retain both paths through one layer after the last disagreement, or through the first if none. Layer \(j\ge2\) is retained with probability at most \(8k\ell_e/R_{j-1}\). At cost at most \(4\Gamma R_j\) for the two arms including links, summing gives \(A=64r\Gamma k b\) as a sufficient bound. CITED · The cover routing and chord constructions build on the earlier routing work cited there.

## Limits

The path marginals must agree even when the couplings do not. A triangle carrying a unit circulation with different return routes chosen at one vertex leaves their difference as an extra residual. An individual clipped walk need no longer be closed. The paper uses further local repairs and a compressed graph to get current cycles.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct bound. A signed current supported on a changed seam might admit this cancellation after a representation expansion. Test whether edge incidences share the same conditional transport law at an intertwiner. A change with the incident representation leaves a bulk residual. Untested.
