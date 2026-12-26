---
name: Prescribed visibility collapse for alcove complexes
does: Collapse a triangulated polytope onto selected boundary facets by solving signed height constraints.
use_when: A relative face poset remains after a matching and its cells can be realized by a simplicial arrangement.
kind: construction
field: Geometric group theory
status: proved
checked: Reader checked height feasibility by path deletion and the relative shelling by ray perturbation
source: https://arxiv.org/pdf/2612.40815 §§7.2–7.3, Proposition 7.9 and Theorem 7.10, pp. 51–54
found: 2026-12-26
---

## Statement

PROVED (geometric step, stated with the hypotheses used in the proof). Let a bounded full-dimensional convex polytope $Q$ of positive dimension be tiled face-to-face by closed simplicial chambers of a locally finite real affine hyperplane arrangement, with boundary supported on arrangement walls. Let $h$ be outside $Q$, on no wall. Keep the subcomplex $P$ of boundary facets of $Q$ whose supporting planes have $h$ on the interior side, including their subdivisions and faces. Then the tiling simplicially collapses to $P$.

CHECKED height recipe for periodic differences. For finitely many types $i$, prescribe $h_{i+n}=h_i+1$. Encode an increase from $i$ to $j+qn$ by an arc $i\to j$ labeled $q\in\mathbb Z$. For a finite graph, increases of at least $\delta>0$ are feasible iff each directed cycle has label sum at least $\delta$ times its length. Orient retained differences as inside $Q$, reverse the rest, and require at least one reversal. These tests apply when those strict differences encode exactly the desired facet sides.

## Why it works

CHECKED. Sum along cycles for necessity. Set $h_i$ to the minimum over paths from $i$ of the terminal baseline $j/n$ plus the sum of $q-\delta$ on the path, including the empty path. Drop nonnegative cycles. Prepending an edge gives the inequalities. The paper has $\delta=1/2$ from two-cycles of lift one. Perturb off other walls while retaining strict signs.

Order simplices by decreasing wall count separating their interiors from $h$. A ray crosses walls only once, so it meets later simplices first. Each simplex meets $P$ and its predecessors collectively in exactly its nonvisible facets and their faces. Each such facet is retained or has a farther neighbor. At a putative extra intersection the ray would enter the simplex just after the point, and a small perturbation through the earlier neighbor would reverse the required order. A retained boundary point instead exits $Q$. Remove simplices in reverse order, pairing new faces by toggling a vertex opposite a visible facet, largest pairs first.

## Limits

The point must realize **all** signs at once. Every simplex has an entering and an exiting facet. Arbitrary triangulations need no such wall order. I did not audit the Coxeter orbit classification or the infinite matching's properness.

## Tried on

- Artin $K(\pi,1)$ conjecture (2026-12-26), ARGUED. Look for the same ordered wall model on finite pieces of the universal cover. Test compatibility of the retained subcomplexes under exhaustion. A model equivalence alone gives no contractibility.
- Yang–Mills (2026-12-26), ARGUED. No evident link from a combinatorial collapse to control of weighted partition masses.
