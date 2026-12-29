---
name: Forcing disjointness by a removable gluing torus
does: Move any second torus decomposition off an irredundant one by turning a surviving crossing into a common fibre slope.
use_when: Minimal intersection leaves annuli in the cut pieces and matching slopes would allow two pieces to merge.
kind: rigidity
field: Three-manifold topology
status: proved
checked: CHECKED by Codex. Checked the slope gluing implication in product collars and the use of one-sided irredundancy.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jsj-decomposition.html — §§2–3, IA 2.27, §§6–7, IA 1.9, 1.2–4
found: 2026-12-28
---

## Statement

PROVED in outline (IA 1.9 and 1.2). Take a compact connected orientable irreducible smooth 3-manifold $M$ (two-sided embedded spheres bound balls). A decomposition here is a finite disjoint family of collared, incompressible interior tori with pieces Seifert fibred or homotopically atoroidal (every fundamental-group-injective torus map is homotopic into the boundary). Require the first decomposition $\mathcal T$ to be irredundant, meaning no proper subfamily still qualifies. Given any second decomposition of this type, possibly redundant, denoted by $\mathcal S$, there is a smooth ambient isotopy moving $\bigcup\mathcal S$ disjoint from $\bigcup\mathcal T$. If both are irredundant, an ambient isotopy can carry one union **onto** the other (IA 1.4). No global least-cardinality test is needed.

## Why it works

CITED. Minimize transverse intersection circles, then straighten the second family through collars of the first. The reduced-position lemma controls spanning arcs and gives essential annuli at surviving crossings. IA 1.1 supplies Seifert structures beside the crossed torus with the same fibre slope. CHECKED local step. In product boundary coordinates choose a primitive fibre vector as first basis vector on either side. A linear gluing matching slopes has matrix $\left(\begin{smallmatrix}\pm1&b\\0&\pm1\end{smallmatrix}\right)$ and carries each circle leaf to a circle leaf. After the boundary isotopy to this form the fibrations glue. Deleting that torus contradicts irredundancy of the first family alone.

CITED. For the stronger conclusion the disjoint-family argument locates parallel tori using tree actions, slides a pair together and repeats. Compose with the inverse of the initial positioning.

## Limits

I did not check the annulus and slope theorems, the parallel-pair argument or geometrisation. One may not infer compatible fibrations merely from a curve on a torus. The existence proof separately uses boundary restrictions and a closed-manifold trichotomy.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. A seam in a four-dimensional Wilson partition function carries a nontrivial weight. Matching a discrete slope gives no rule for removing that weight.
