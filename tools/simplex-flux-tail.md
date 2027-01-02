---
name: Simplex energy tails with flux tests for the low modes
does: Bound a constrained Sobolev quotient by finite matrices without imposing boundary conditions on the polynomial projection.
use_when: Projection destroys face constraints and high modes must be bounded independently of aspect ratio.
kind: bound
field: Finite element analysis
status: proved
checked: CHECKED by Codex · rederived the degree eigenvalue, the tail coefficient and the integration-by-parts step
source: https://hexagonmath.org/2612.09616v1 · §3, weighted tail and finite flux test, (M1)–(M2)
found: 2026-12-29
---

## Statement

PROVED. Let \(K\) be a nondegenerate tetrahedron of diameter one, \(u\in H^1(K;\mathbb R)\) have zero integral on each face. Optionally impose zero volume mean. Let \(p\) be its \(L^2\) projection on polynomials of degree at most five. Take a basis \(b\) of this space (its mean-zero part if using the extra condition). With vertices \(v_i\) and barycentric coordinates \(\xi_i\), put
\[
 A=\sum_i\xi_i v_iv_i^T-xx^T,\qquad L=-\mathrm{div}(A\nabla).
\]
Choose independent polynomial vector fields \(Q_i\) with constant normal component on each face and divergence of degree at most five. Form the Gram matrix \(M\) of the fields, \(D_{ij}=(\mathrm{div}Q_i,b_j)\), \(H_{ij}=(b_i,(54-L)b_j)\) with volume inner products. If \(t=54s-1/4>0\) and \(H/t-D^TM^{-1}D\prec0\), then \(\|u\|_2^2\le s\|\nabla u\|_2^2\).

## Why it works

CHECKED. The covariance \(A\) kills face normals and is bounded by \(I/4\) by the range of each projection. On degree \(n\) modulo lower terms, differentiating \(x x^T\nabla\) gives \(n(n+3)\). Symmetry makes this exact on orthogonal layers. Subtract finite projections in the weighted energy and then take the limit. Degree six costs 54, hence \(54\|u\|^2\le\|\nabla u\|^2/4+c^THc\) for \(p=b c\). Test **the original function** against the fluxes. Boundary terms vanish and \((Q_i,\nabla u)=-(Dc)_i\), so Bessel gives the required lower bound \(c^TD^TM^{-1}Dc\) on energy.

## Limits

The matrix test is sufficient. Bad flux spaces can lose coercivity. The bound on a rescaled tetrahedron acquires diameter squared. I did not replay the authors’ reference matrices or the geometric covering.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No immediate use. A group analogue needs a weighted energy diagonal on representation layers and control of the interacting density. Test a one-plaquette character cutoff first. Loss exponential in the bare coupling kills that version. Untested.
