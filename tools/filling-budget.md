---
name: A puncture-weighted obstruction to simultaneous filling
does: Convert disjointness and filling demands into opposing strict and weak bounds on the same additive budget.
use_when: Pairs of supports can be packed disjointly but overlapping pairs are required to cover the surface.
kind: bound
field: Topology of surfaces
status: proved
checked: Codex checked the component incidence count and the two punctured-sphere constraints on relative weights.
source: [A nine-vertex obstruction to preserving loxodromics in mapping class groups](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.28/nine-vertex-obstruction.pdf) · §4 pp. 6–7, Lemmas 4.1–4.2, Remark 4.3 and §5 Theorem 5.2
found: 2026-12-29
---

## Statement

PROVED. Take a connected oriented finite-type surface $X$ without boundary, with $p$ punctures, $\chi<0$ and $3g-3+p>0$. Multicurves consist of disjoint essential nonperipheral simple closed curves, no parallels within one family. For two in minimal position separate common components by parallel displacement. If $d,q$ count disk and once-punctured disk components outside a thin neighbourhood of their union, put
$$r(A,B)=3i(A,B)-3d-q,\qquad N=-3\chi(X)-p.$$
If both $A,B$ miss both $C,D$ geometrically then $r(A,B)+r(C,D)\le N$. If $A,B,C$ are nonempty, $A$ misses $C$ and together they fill (every essential nonperipheral curve meets some member), then $r(A,B)+r(B,C)\ge N+1$.

## Why it works

PROVED. Use $3\chi+p$ counting old punctures only. It is additive along circles and positive on just the two small types of pieces, with weights 3 and 1. Fill in small complementary components to get the packing bound. For the second inequality cut first along $B$. In each piece $R$ the excess equals the small-piece weight after both arc colours are cut minus the two weights for separate cuts. Pure pieces give zero and connectivity forces a mixed piece.

CHECKED. In a mixed piece, if one colour already cuts into small pieces, each further arc gains three, whereas cutting the other colour alone gains at most two on its first essential arc and at most three thereafter. Otherwise make the two partial partitions vertices of a bipartite graph, full faces the edges. It is connected by crossing arcs one at a time. Each side has a nonsmall vertex, so full faces outnumber the small vertices by at least one. Root a spanning tree at a nonsmall vertex. Each disk vertex has a distinct disk parent edge, paying its extra two units. This proves strictness.

## Limits

For disk weight one, once-punctured weight $\lambda$, the mixed examples in Remark 4.3 cap the gain by $\min(1-2\lambda,\lambda)$, optimized at $1/3$. I did not check the full mapping class reduction or graph minimality.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. An overlap surplus from incidence alone would also apply to abelian variables.
