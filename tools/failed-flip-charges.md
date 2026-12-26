---
name: Endpoint charges for failed geometric flips
does: Certify that each admissible drawing permits at least one repair plan by ruling out a charged hitting set.
use_when: Many combinatorial routings exist and each needs some strictly convex triangle pairs.
kind: local-to-global
field: Discrete geometry
status: proved
checked: CHECKED the angle and hitting-set argument. Finite drawing catalogues not replayed.
source: https://hexagonmath.org/2612.08261v1 §4 Certificates independent of the drawing, angle proposition
found: 2026-12-26
---

## Statement

PROVED, in the following sufficient setting. Use a straight-edged disk with triangular or simple quadrangular outer boundary, nondegenerate triangular sectors and at least five positive sectors at each interior vertex. A finite family of plans has omission sets $M_i$ of triangles. For each possible omission $f$ specify eligible internal sides $E(f)$ with triangles on both sides. A plan succeeds if for each omission some eligible pair has strictly convex union.

For every set $B\subseteq\bigcup_i M_i$ meeting every $M_i$, try to assign each distinct edge of $\bigcup_{f\in B}E(f)$ to one endpoint. Allow interior vertices and at most one boundary corner for a quadrangle, no boundary corners for a triangle. Capacity is two, and a pair at one vertex must bound a common triangular sector. If no such assignment exists for any $B$, then for every drawing there is a successful plan. The choice may depend on the drawing.

## Why it works

CHECKED by contraposition. Pick a failed omission per plan. Every eligible union there has a shared endpoint with adjacent angles totalling at least $\pi$. Charge it there. At a boundary vertex this requires a reflex or flat corner. At an interior vertex two disjoint pairs would consume $2\pi$ while leaving a positive sector. Thus the consecutive pairs intersect pairwise, which permits at most two in a chain or cycle of length at least five. In the paper a two-colouring produces the plans. The mixed dual is connected off omissions when the monochromatic subgraph has cycle rank equal to the number omitted, by Euler's formula. Switching adjacent pairings merges its circuits.

## Limits

A feasible charge need not be realizable. Small valence invalidates the count. If a repair requires simultaneous flips one must also prove compatibility. The paper uses separated omissions and a mixed neighbour with a unique monochromatic side. I did not check all polytope reductions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no geometric angle budget for labelled Wilson surfaces.
- Hamiltonian tetrahedralization of convex polytopes (2026-12-26) — PROVED local test in the source. Search first for an admissible blocking set on a new cut piece before enumerating coordinates.
