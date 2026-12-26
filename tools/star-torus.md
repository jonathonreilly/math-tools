---
name: Two valuations agreeing through the faces of a flat mesh
does: Keep every edge and triangle cost fixed on a periodic grid while changing the global alternating sum by the inverse mesh squared.
use_when: An extended observable is inferred solely from its restrictions to proper faces.
kind: counterexample
field: Metric geometry and quantum information
status: proved
checked: CHECKED by Codex by summing the Euler characteristics of vertex links.
source: https://arxiv.org/pdf/2612.41042v1 — §3, Theorem 1, (8)–(9)
found: 2026-12-26
---

## Statement

PROVED. Tile the unit flat three-torus by cubes of side $a=1/N$, $N\ge4$ even. Split each cube into the regular tetrahedron on its four even vertices (sum of grid coordinates even) and four corner tetrahedra at odd vertices. For any set cost $P$ use
$$A(P)=\sum_{\text{tetrahedra}}P-\sum_{\text{faces}}P+\sum_{\text{edges}}P.$$
There are two costs on the entire vertex set agreeing on all edges (length) and faces (half perimeter) with $A=0$ and $A=N^2$ respectively. They are realizable by spectral points in the paper's normalization using CITED tensor spectrum results.

## Why it works

Place each coordinate cycle on a regular $N$-gon of side $a$ in its own orthogonal plane. Every grid cube embeds isometrically as a Euclidean cube. On convex hulls use the first intrinsic volume, normalized to length on segments. Its tetrahedral value is the sum over edges of length times exterior angle divided by $2\pi$. The equal counts of incident faces and tetrahedra at each edge and the $2\pi$ angle sum give zero.

Alternatively assign even vertices price $a/\sqrt2$ and odd ones $a(1-1/\sqrt2)$. Sum vertex prices for each set of size at least two. Every axial edge and every even diagonal has the required length, hence each triangle works. CHECKED. A vertex contributes its price times the Euler characteristic 2 of its link. Half the vertices have each parity, so $2\sum_v\rho_v=N^3a$.

## Limits

The constructions need only agree on mesh edges. A nonedge can distinguish them. The global spectral realizability is cited and was not verified from the tensor axioms.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, failed as a Wilson counterexample. It warns against reconstructing a pressure defect from lower-dimensional faces without a gluing identity. These valuations have no demonstrated Wilson transfer realization.
