---
name: Adding one spline defect by a stress annulus
does: Surround any inner triangulation by a ring that adds exactly one independent cubic spline excess.
use_when: Local linear dependences can be transported into sectors with opposite endpoint loads.
kind: construction
field: Spline theory
status: proved
checked: Reader recomputed the rational load matrix and seam loads. Lean checked the reduced nullspace. Determinant scaling and counts checked by hand. No replay of the authors’ Lean files.
source: https://arxiv.org/pdf/2612.40071v1 §4.1–4.2, Lemma 6 and Theorem 7, pp. 10–11, Appendix A
found: 2026-12-26
---

## Statement

PROVED. Let a simple counterclockwise n-gon have 0 in its kernel interior, with the fan from 0 a tiling by positively oriented triangles. Triangulate its one-third homothetic copy by F without extra boundary vertices. Map C=(1,−1) and its horizontal-axis reflection D to each consecutive pair by a linear map. Take the remaining model points as follows.
\[
 C'=(8,-8)/24,\quad R=(12,-3)/24,\quad L=(9,0)/24,\quad M=2L .
\]
Let D′ and R′ reflect C′ and R. Use four reflection-invariant triangles with vertex sets \(\{C,D,M\},\{R,R',M\},\{R,R',L\},\{C',D',L\}\). Add the triangle on C,M,R, the one on C,R,C′ and the one on C′,L,R, together with their reflections. The dimension of globally C¹ piecewise cubics minus \(3V+T-E_i+\sigma\) increases by exactly one relative to F. V,T,E_i count vertices, triangles and internal edges. σ counts interior vertices whose incident edges lie on two lines.

## Why it works

CITED stress formula, rederived in Appendix A. Excess equals stress dimension minus σ. Edge stresses sum to zero on each triangle and the load at v is the sum over incident interior edges vw, including those to boundary vertices w of
\(x_{vw}(1,w-v)[w,p,q]/([v,w,p][v,q,w])\),
with [ ] signed double area and p,q opposite vertices ordered for positive denominators. Only the true boundary edges are set to zero. For one sector set CD to zero and leave the three future seams free.

CHECKED independent derivation of Lemma 6. Leave weights \((a,b,c,d,e,f)\) on \(DM,MR,MR',C'R,D'R',LR'\) respectively. Solve one missing edge by the zero-sum rule in each triangle, in order CDM, CMR, DMS, MRS, CRU, DSV, LRS, URL, VSL, LUV, where \(S=R',U=C',V=D'\). This determines the other ten weights without division. Five of the twelve load equations suffice. After dropping nonzero factors, the scalar and vertical equations at M, horizontal and vertical at L, then scalar at R are
\[
 b+c=0,\quad 16a-b+c=0,\quad 2(b+c)+d+e=0,\quad
 7(b+c)+8(d-e)-14f=0,\quad 8a+7b+c+24d-28f=0 .
\]
Thus \(b=-c=8a,\ e=-d,\ 8d=7f\), then \(d=7a,\ f=8a\). Substitution zeros all twelve load components, and the three future seam weights vanish. [Rational reconstruction](../work/2026-12-25/b04/sector.py) gives the rational factors and integer rows. [Lean](../work/2026-12-25/b04/Sector.lean) checks the five-equation implication and the full reduced system in the kernel. The derivation of those rows from the geometry is outside Lean.

For a=1, outer loads at C,D are \((-14/9,7C/6),(14/9,-7D/6)\), inner ones \((0,21C'/2),(0,-21D'/2)\). CHECKED. A linear map A divides the scalar load by det A and multiplies the vector load by A/det A. Hence neighboring scalar equations force the sector multipliers divided by determinants to agree. Then both vector pairs cancel, leaving F free. No new singular vertex occurs by the displayed directions. With F a diagonal triangulation the counts are 6n, 11n−2 and 16n−3, giving dimension 13n+2.

## Limits

Degenerate fans invalidate the scaling. Additional subdivisions at the interface change the local system. The local rank is essential for exactness.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no Wilson use seen. A null stress is a linear dependence with no positivity estimate.
- Multivariate spline dimension problem (2026-12-26) — ARGUED, open. Test whether a sector with the same seam cancellation exists at other degrees and smoothness orders.
