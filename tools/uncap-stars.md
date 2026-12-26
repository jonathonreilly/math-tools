---
name: Uncapping and interpolation on rigid stars
does: Counts only vertices supporting facet dependencies when bounding parallel redrawings.
use_when: Evaluations are independent globally but many vertices lie on pyramidal facets.
kind: rigidity
field: Polytope theory
status: proved
checked: Codex — checked propagation across ridges and interpolation on the remaining boundary
source: https://hexagonmath.org/2612.08332v1 §§5–6, Theorem B and uncapping lemma
found: 2026-12-26
---

## Statement

PROVED. Let \(Q\subset\mathbb R^d\) be a full dimensional convex polytope, \(d\ge3\). Assign a vector \(u_v\) to each vertex so \(u_v-u_w\) is a real multiple of \(v-w\) on every edge. Let \(\rho\) be the dimension of this space modulo translations. Let \(A\) span the affine dependencies within individual facets, extended by zero, and \(U\) be the union of their supports. For a set \(S\), dependencies are coefficient lists with zero sum and zero vector-weighted sum. Put \(\kappa=\dim\operatorname{Dep}(U)-\dim A\). Then
\[
 \rho\ge2\implies |U|\ge2+(d-1)\rho,\qquad
 \dim A\ge(d-1)(\rho-1)-\kappa .
\]

## Why it works

PROVED. For generic \(y\), evaluate \(1,t^d,t^{j-1}\langle u_v,y\rangle\) on the vertices, with \(t=\langle v,y\rangle\), \(1\le j\le d-1\), and a basis of redrawings modulo translations including the identity. Independence on all vertices uses the graded Lefschetz argument in §5.

CHECKED. At a vertex outside \(U\) every incident facet is a pyramid with it as apex. Triangular faces force one common dilation plus translation per facet. Two shared vertices across a ridge force agreement. Thus each connected component of such vertices and its incident facets carry a single affine dilation per redrawing. A combination vanishing on \(U\) is a polynomial in \(t\) of degree at most \(d\) there. A boundary of at least \(d+1\) distinct vertices forces vanishing everywhere on this component.

PROVED. If the component misses a facet and has smaller boundary, the separating ridge cycle forces exactly \(d\) independent boundary vertices forming a simplex. Remove the simplicial cap, preserving \(A,\rho\), and induct. Meeting every facet would force rigidity.

## Limits

General removal of \(\kappa\) remains open in higher dimensions. I did not independently rebuild the Lefschetz input or verify every cap incidence.

## Tried on

- Polytope Lefschetz conjecture (2026-12-26) — PROVED when \(\kappa+(\dim A\bmod(d-1))\le d-2\) by integer rounding.
- Yang–Mills (2026-12-26) — ARGUED. No direct use. Even exact agreement on finitely many boundary probes need not imply polynomial dependence of bounded degree.
