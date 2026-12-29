---
name: Distance from two poles of a partition logarithm
does: Recover a marked distance and total path mass from a formal partition sum with hidden connected blocks.
use_when: Singleton labels can be varied algebraically and a large connected block has its own highest variable.
kind: local-to-global
field: Tree reconstruction and formal series
status: proved
checked: Codex checked connectivity, first possible degree and the uncancelled coefficient by hand.
source: https://doi.org/10.5281/zenodo.25653874 (§§2.1–2.2, pp. 2–4)
found: 2026-12-26
---

## Statement

PROVED. Let \(H\) be a finite tree with positive integer masses \(D_v\). Over a characteristic-zero field, sum over partitions into connected blocks \(I\) the products of
\[
 q^{|I|-1}(M_I+O(q)).
\]
The corrections are polynomial in the coordinates at each order. Each leading term is linear in coordinates \(X_i\) of indices at most \(D(I)=\sum_{v\in I}D_v\), with coefficient one at \(X_{D(I)}\) above a fixed threshold \(B\). Write \(Z_v=M_{\{v\}}\ne0\). Take marked \(u,v\) of masses above \(B\) whose two labels are independent and whose span contains no other label. Make those labels coordinates, changing only indices at most \(\max(D_u,D_v)\). Divide the sum by \(\prod Z_w\) and take the formal log. In its \(q^j\) coefficient extract \(Z_u^{-1}Z_v^{-1}\) over the field of remaining coordinates. The first nonzero \(j\) equals the distance. There the largest index is \(D(P)\) for the connecting path \(P\), with coefficient
\[
 \left.(\prod_{w\in P\setminus\{u,v\}} Z_w)^{-1}\right|_{Z_u=Z_v=0}.
\]

## Why it works

CHECKED. After division one has disjoint activities, including positive-order singleton corrections. Temporarily give each its own symbol. A monomial involving disconnected supports has zero log coefficient since deleting unrelated symbols factors the sum. A connected family at degree \(j\) covers at most \(j+1\) vertices, as each additional support meets the union. All other label denominators are units at the extraction point. Both marked poles therefore require the full path. At equality only leading nonsingletons on the path can occur. Every proper segment misses the highest variable and no path label denominator can introduce it. The single whole-path block occurs with coefficient one.

## Limits

ARGUED. A third label in the span invalidates the Laurent argument. Analytic convergence plays no role. For a graph with several shortest paths their contributions need not separate.

## Tried on

- Stanley's tree reconstruction question (2026-12-26). PROVED. Group small branches at roots, grade cuts by the deficit of large components, and factor the top layer into labels. Distances among all visible leaves reconstruct their spanning tree, including vertices of degree two.
- Yang–Mills (2026-12-26). ARGUED. One could mark two seams in a connected expansion to locate the first winding contribution. The identical support argument holds for abelian weights and gives no absolute tail at weak coupling. Failed as a gap estimate.
