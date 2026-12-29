---
name: Two-sided vertex-figure cuts
does: Turn the excess of two-faces over edges into a sum of uncut edge surpluses in vertex figures.
use_when: A face count has no useful flag inequality but a height orders all vertices.
kind: local-to-global
field: Convex polytopes
status: proved
checked: Polygon intersections, rank budget and boundary examples by Codex
source: https://zenodo.org/records/25638065/files/fvec6.pdf pp. 2–6, Prop. 2.3, Lemma 3.1, Props. 3.2 and 4.3
found: 2026-12-26
---

## Statement

PROVED. For a convex $d$-polytope $P$, $d\ge3$, choose a linear height distinct on vertices. In the vertex figure $Q_v$, color the vertices by the signs of the height changes along the corresponding edges of $P$. Write $m_\pm$ for the numbers of edges internal to each color and $D_v=m_++m_- - f_0(Q_v)$. Then
$$2(f_2(P)-f_1(P))=\sum_v D_v.$$
For $d\ge6$, $D_v\ge d-6$ at nonextrema and $D_v\ge d(d-3)/2$ at the two extrema. In dimension six the first three vertices from either end contribute at least $9,4,1$ respectively, so $f_2-f_1\ge14$.

## Why it works

Each polygon counts exactly at its two extrema by the tangent cone criterion. Each original edge costs one at both ends. The sign classes in every face are connected when nonempty by monotone paths.

In dimension six a proper cut thus gives $D_v=r_++r_--2$ with $r$ the cycle rank. If one side is a tree choose a leaf or isolated point $w$. In the four-dimensional figure at $w$ discard at most one same-side neighbor. The remaining graph has $t\ge4$ vertices of degree at least three. Replace each edge by the opposite boundary path around its polygon at $w$. Connectivity of the cut in that polygon puts this path in the other side. CHECKED. Two polygons meet only in $w$ or a common edge there, and no interior point of the path can be a neighbor of $w$ (a chord would be a face). Thus subdivision preserves rank at least $3t/2-t+1\ge3$. If neither side is a tree both ranks are positive. A singleton side loses at most $k-1$ of at least $5k/2$ edges on $k\ge6$ vertices, giving $D_v\ge4$. At an extremum all edges survive.

For general $d$, in a proper cut of a $j$-polytope the largest monochromatic face dimensions $a,b$ satisfy $a+b\ge j-1$. Induct at the highest negative vertex. Lift the lower face of its figure and take a facet missing the vertex in the lifted upper face. This gains one dimension in total. A singleton negative side uses a facet missing it. Within the positive side count upward edges, losing one at the top and gaining at least $a-1$ at the bottom of the chosen face if $a>0$. Reverse for the other side. This gives $D_v\ge a+b-4$ for $j=d-1$.

## Limits

CHECKED. A 4-simplex split $2+3$ gives $1+3-5=-1$. In a 6-simplex the terms are $(i-3)^2$ for $i=0,\ldots,6$. No audit of the equality classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Wilson plaquettes lack a convex face lattice with these induced cuts.
- Seven-dimensional unimodality (2026-12-26) · ARGUED, open in the source. Try the same extrema count on three-faces. Test whether uncut polygons dominate uncut edges locally before summing.
