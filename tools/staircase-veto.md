---
name: Boundary test for a contraction through an apex
does: Exclude contraction candidates by reading signed partial sums on a staircase path.
use_when: A triangulated base is capped by an opposite apex and the cells are products of ordered simplices.
kind: local-to-global
field: Toric geometry
status: proved
checked: CHECKED by hand the homogeneous signs, path differences and the turn exclusion.
source: https://arxiv.org/pdf/2612.36736v1 §§2–3 Proposition 2.2 and Lemmas 3.1–3.2, §§5–6 pp. 7–8
found: 2026-12-29
---

## Statement

PROVED reduction. Let $K$ be a full-dimensional convex polytope with $0$ interior and a geometric triangulation. Take the complete simplicial fan with top cones on $(u,1)$ over top simplices and bottom cones joining $a=(0,-1)$ to the lifted boundary facets. For rational data consider a contractible wall relation involving $a$. Use the CITED cone extension condition for positive and negative supports $P,M$ of an oriented relation. Whenever $L$ avoids both supports and $M\cup L$ is a cone, $M\cup L\cup(P\setminus\{p\})$ is a cone for each $p\in P$.

Then $a$ is positive and for some top simplex $S$ the relation is
$$a+\sum_{u\in S}\lambda_u(u,1)=0.$$
The $\lambda$ are affine coordinates of 0 in $S$. Every positive coordinate must be opposite a facet on $\partial K$.

## Why it works

CHECKED. A negative apex would put the common vector in the relative interior of a cone containing the apex and also in the convex upper support, impossible by the fan intersection rule. A maximal cone on $M$ with extra rays $L$ outside the supports contains exactly $|P|-1$ positive rays by extension and dimension (all of $P$ cannot span a cone). Omit $a$ to get $S$, then omit each other positive ray to force its opposite face onto the boundary.

For a full-dimensional product cell use the two signed affine coordinate lists of the projected origin. Follow the staircase, writing the cumulative column mass through column $i$ when leaving it horizontally and cumulative row mass through row $j$ when leaving it vertically. Prepend 0 and append 1. Consecutive differences are the node weights since projecting adds masses within rows or columns. A positive weight at any turn vetoes the path. Swapping the two steps supplies the neighboring simplex across that facet.

## Limits

ARGUED. Passing is only necessary. Even a cell boundary can be internal to $K$. Neither the cited equivalence nor the entire sevenfold case list was rechecked.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen.
- Connectivity of triangulations in dimension three (2026-12-29) — ARGUED untested. The test only eliminates moves using the cap. First find whether an internal circuit is still free to flip.
