---
name: Independent facet stresses modulo symmetric stresses
does: Turn local equilibrium stresses into a lower bound on global vertex–facet incidences.
use_when: A symmetric framework has small intersections that carry no internal stresses.
kind: local-to-global
field: Convex polytopes
status: proved
checked: CHECKED here, direct-sum argument, polarity choice and final dimension inequality by hand
source: https://arxiv.org/pdf/2612.32282v1 §2.1 pp. 3–5, Lemma 2.5 and Proposition 2.6
found: 2026-12-22
---

## Statement

PROVED with CITED rigidity inputs. For a full-dimensional centrally symmetric convex 5-polytope $P$ put $N=f_0+f_4$, where $f_i$ counts $i$-faces and $f_{ij}$ counts incident $i,j$ pairs. Then $f_{04}\ge4N-8$. The reusable step is that for any two distinct nonopposite facets, their equilibrium stress spaces extended by zero are independent even modulo the centrally symmetric stresses, for the compatible antipodal triangulation of the 2-faces.

## Why it works

Rank antipodal vertex pairs and triangulate faces by pulling the first vertex. No proper face contains both vertices of a pair. A stress is an edge weight with zero weighted sum of outgoing edge vectors at every vertex. If stresses on $F,F'$ sum to an antipodally invariant one, a nonzero edge of the first must also lie in $F'$ or $-F'$ since otherwise its opposite has no support. These two intersections are vertex-disjoint. Each has dimension at most three and zero stress space after triangulation (CITED rigidity). Thus the first stress vanishes, then the second.

Write $g(F)=f_{03}(F)-3f_0(F)-3f_3(F)+10$ for facet stress dimension and $G$ for its sum over one facet per pair. Use Lemma 2.5 and (2.7) with the cited rigidity bounds
\[
 G+G^\circ\le f_{04}-4N+18,\quad
 T=5+G+(f_{04}-4N+8)/2,\quad T_{\rm sym}\ge(T+5)/2
\]
for total and invariant stress dimensions. CHECKED a strict violation allows polarity so $G\le4$. Two pairs then carry at least $G/2$ in total. Independence gives $T\ge(T+5+G)/2$, contradicting $T<5+G$.

## Limits

Intersections of higher dimension may themselves support stresses. I did not replay the paper's Lean projects, the general rigidity results or all the small facet cases used later.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Overlapping boundaries carry their own gauge-invariant loops, so the zero-space premise is unavailable.
- Kalai’s face-count conjecture in dimension six (2026-12-22) — ARGUED first subtract the intersection stress dimensions. If they absorb the facet contribution this counting argument fails.
