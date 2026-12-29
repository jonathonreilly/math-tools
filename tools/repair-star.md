---
name: Reducing arbitrary new vertices in a colouring repair to one star
does: Turn an unrestricted small extension of a two-colourable 5-graph into a finite search on the original vertices and one extra point.
use_when: A repair may use fresh vertices but its edge budget barely covers the old vertex set.
kind: local-to-global
field: Hypergraph colouring
status: proved
checked: CHECKED (Codex) by deriving the degree threshold, shared-edge count and two-colour test. I did not replay the orbit searches.
source: https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/24813592_property_b_uniformity_5/files/propb5.pdf pp. 3–5, §3.2, steps 2–5
found: 2026-12-28
---

## Statement

PROVED reduction. Let $H$ be a two-colourable 5-uniform hypergraph on 17 old vertices. If adding at most six 5-edges on any enlargement makes it non-two-colourable, there is such a repair within the same budget using only old vertices or a single new vertex incident with at least five added edges. With at most four additions only the internal case is needed. The conclusion concerns existence. Other extensions may also work.

## Why it works

CHECKED. If a new vertex misses an old vertex among its co-neighbors, identify them. Uniformity survives, repetitions may be discarded, and any colouring of the quotient would lift. Iterate. A remaining new vertex must see all 17 old vertices, requiring at least five edges. If two remain and both appear in every added edge, opposite colours on them extend an old colouring. Otherwise one has degree five. The two share at least $5+5-6=4$ edges, so this vertex sees at most $4\cdot5-4=16$ old points, impossible.

With one survivor, for each colouring of the old edges and the internal additions, consider the four-point petals at the new center. Extension fails exactly if there is an all-zero petal and an all-one petal. This is a finite two-sided covering condition on old colourings.

## Limits

ARGUED. Allow added edges that reinstate previously removed edges after merging. Forbidding those images would break the reduction. At seven additions the shared-edge count can drop to three. The separate cyclic sweep in the paper excludes only specified symmetry classes.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no colouring repair interpretation.
- Property B at uniformity five (2026-12-28) — PROVED reduction used around the 51-edge Abbott–Hanson–Toft example. The computer exclusions are CITED only and leave unrestricted smaller examples open in the paper.
