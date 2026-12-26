---
name: Angle-dependent edge interpolation
does: Turns one inequality on a labeled triangle into a path-stretch bound on planar Delaunay graphs.
use_when: An ordinary interpolant must cross many thin triangles but adjacent opposite angles satisfy an order constraint.
kind: local-to-global
field: Computational geometry
status: proved
checked: Codex · Checked the telescoping including edge and vertex contacts. Did not replay the optimum or the programs.
source: https://arxiv.org/abs/2612.41435 §3.3 and https://github.com/MoGuanlin/Ramulus/blob/v1.0/delaunay-stretch-factor/proofs/proof_direct.tex §§5.1–5.2
found: 2026-12-26
---

## Statement

**PROVED** in the linked companion proof. In a finite straight-line triangulation of a convex polygon assume opposite angles across every interior edge sum to at most $\pi$. Give each vertex a real label $h$, with $|h_A-h_B|\le|AB|$ on edges. For every labeled edge $e$, $X\in e$ and $0<\theta<\pi$ suppose $R_e(\theta,X)$ is independent of endpoint ordering, agrees with labels at endpoints, and is nondecreasing in $\theta$. For every ordered pair of different sides $e,f$ of each triangle, opposite angles $\alpha,\beta$, assume
\[
 R_f(\pi-\beta,Y)-R_e(\alpha,X)\le V|XY|,\qquad X\in e,\ Y\in f,\quad V\ge1 .
\]
Then $|h_p-h_q|\le V|pq|$ for all vertices. If the recipe works for all admissible labels, shortest edge paths have stretch at most $V$.

## Why it works

**CHECKED.** Cut the straight segment at crossings and vertices. At a crossing the outgoing argument $\pi-\beta$ dominates the incoming angle in the next triangle. The sum of local increases exceeds the endpoint increase by nonnegative jumps. Vertex terms cancel exactly and segments along edges between successive vertices use the label inequality. Reverse the traversal. For the path bound use distances from $p$ as labels.

## Limits

The hard optimization lies in constructing readings. A search can normalize edge length to one and use position and normalized label difference, then impose reflection symmetry. The article sketches two proofs of a sharp constant. Only the direct proof's reduction is used here.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** One would need an ordered interface variable with a provable nonpositive reset cost between slabs. Reflection positivity alone supplies no analogue of the angle sum.
