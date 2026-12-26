---
name: Shortening parameter families on disjoint time blocks
does: Combine incompatible local path replacements into one continuous shortening with cost depending only on parameter dimension.
use_when: Each small patch admits an endpoint-preserving deformation but there is no continuous global choice.
kind: local-to-global
field: Riemannian geometry
status: proved
checked: Codex checked the color multiplicity, length split and the threshold for a full replacement.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Infinitely-many-closed-geodesic-images-on-every-Riemannian-sphere-September-24-2026/paper.pdf §4, local path replacement, shortening one block and coloring a finite family
found: 2026-12-26
---

## Statement

PROVED. Let M be a compact simply connected Riemannian manifold and $j\ge0$. There exist $a_j,H_j>0$ such that for $a\ge a_j$, every continuous family of loops of length $<a$, indexed by a finite polyhedron of dimension ≤ j, deforms through loops of length $<a+H_j$ to one of length $<a-1$. Use the strong $H^1$ topology. Neither constant depends on the triangulation size.

## Why it works

PROVED. Normalize to constant speed. Locally replace a prefix by a spoke from the initial point to the current vertex, advancing a piece at a time. With unit-Lipschitz rescaled pieces, choose prototype shortest spokes and short connectors for nearby endpoints. Their lengths are ≤ $D=\operatorname{diam}M+1$. Only one spoke plus one piece is active. Simple connectivity supplies endpoint-fixed homotopies between bounded-speed prototypes. Polygonal interpolation, nearby endpoint corrections and compactness of the bounded-speed pairs in the uniform topology give a common length overhead C. Thus a single block finishes at length ≤ D and costs ≤ C throughout, irrespective of its number of pieces.

CHECKED. Pick $B/2>D+jC+2$, $k=\lfloor a/B\rfloor\ge j+1$. Use k equal time blocks subdivided into $\lceil a/k\rceil$ pieces each. Subdivide the parameter space so closed vertex stars fit local recipes. Color a barycenter by the dimension h of its face. At vertex v run the recipe for block $h+1$ to fraction $\min(1,(j+1)\lambda_v)$ using its barycentric weight. Within a simplex colors differ. At most $j+1$ blocks change, one completely, and zero weight glues to the identity. Hence $H_j=(j+1)C$. For length $L\ge a/2$ remove $L/k\ge B/2$ at cost ≤ $D+jC$. Otherwise use $L+H_j<a-1$ for $a>2(H_j+1)$.

## Limits

This controls length during the deformation. Timing a long prefix in a short interval can increase energy. I did not check the full strong-topology arclength construction. Costs grow with j.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. Applying a separate color for every independent fine field coordinate loses cutoff uniformity. The argument also gives no measure comparison.
- ARGUED · Closed-geodesic infinitude on compact simply connected manifolds (2026-12-26) · The fixed-dimensional step applies. Uniformity in degree requires extra structure, such as the [filtered cut and join](filtered-cut-join.md).
