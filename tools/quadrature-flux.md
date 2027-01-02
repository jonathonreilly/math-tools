---
name: From face cancellation to a uniform weak residual
does: Turn second-order nodal errors with third-order face sums into an edge flux and a small mass-scaled source.
use_when: Cellwise consistency fails pointwise and dividing by the smallest area destroys convergence.
kind: multiscale
field: Numerical geometric analysis
status: proved
checked: CHECKED by hand the local decomposition, flux norm and mesh dependence. Geometric consistency inputs not independently derived.
source: https://hexagonmath.org/2612.09447v2 Lemma 4.3 pp. 31–32, Lemma 8.3 p. 53
found: 2026-12-29
---

## Statement

PROVED as used in the paper. CHECKED abstract form. On a finite triangular mesh write \(h_f\le h\) for face sizes with \(\sum_f h_f^2\le C\), at most two faces per edge, edge lengths comparable to incident face sizes, and \(m_i\asymp\sum_{f\ni i}h_f^2>0\). For each face let \(|c_{i,f}|\le A h_f^2\) and \(|\sum_{i\in f} c_{i,f}|\le A h_f^3\). Then \(R_i=\sum_{f\ni i}c_{i,f}=b_i+\sum_j J_{ij}\) with \(J_{ij}=-J_{ji},\ |J_{ij}|\lesssim A\ell_{ij}^2,\ |b_i|\lesssim Ahm_i\). In particular
\[
 |\langle R,y\rangle|\lesssim Ah\left(\sum_i m_i y_i^2+\sum_{ij\in E}(y_i-y_j)^2\right)^{1/2}.
\]
Constants depend only on the mesh bounds. The same construction commutes with time differentiation on a fixed mesh.

## Why it works

CHECKED. Choose a fixed anchor \(i\) per face \(ijk\). Pairing with \(y\) gives \(c_j(y_j-y_i)+c_k(y_k-y_i)+y_i\sum c\). Assign each difference to its oriented edge and the sum to \(i\). The squared flux sum is \(O(A^2\sum_f h_f^4)=O(A^2h^2)\). Apply Cauchy–Schwarz separately in edge and mass norms. PROVED in the source, common-side normal fluxes change sign under interchange of adjacent cells and the constant-value face formula gains a power in the mass discrepancy.

## Limits

The extra order in the face sum is necessary for this argument. A weak estimate is insufficient by itself for maximum norms. Four-dimensional meshes require different size powers and a correctly scaled energy.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested as a cancellation check. For blocked Wilson observables first isolate paired interface errors with opposite orientations, then test the leftover on a constant field. A nonzero extensive residual kills this use before any gap argument. The identity is group-blind.
