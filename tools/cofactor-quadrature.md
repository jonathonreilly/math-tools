---
name: Exact discrete curl cancellation with inexact rational mass integrals
does: Preserve physical gradients and commuting weak mixed derivatives on curved mixed meshes.
use_when: A map Jacobian creates rational basis functions but antisymmetrizing before integration cancels it.
kind: construction
field: Finite elements
status: proved
checked: Codex checked the two-dimensional degrees, mass cancellation, boundary signs and underintegration example by hand.
source: https://arxiv.org/pdf/2612.36582v1 §§2–5 pp. 4–11, Propositions 1–2, Theorem 1 and Remark 2, §6 pp. 12–16
found: 2026-12-28
---

## Statement

PROVED two-dimensional version. Take a conforming mesh with matching traces and positive Jacobian, triangles and quadrilaterals mapped by \(P_M\) and \(Q_M\) maps respectively, \(1\le M\le N+1\) locally. Use continuous pullbacks \(P_{N+1},Q_{N+1}\) and discontinuous Cartesian components with pullback \(R/\det J\), where \(R=P_{N+M-1}\) or \(Q_{N+M}\). Here \(P\) bounds total degree and \(Q\) degree per variable. Use the same positive quadrature, injective on \(R\) under evaluation, exact on \(P_{2N}\) or \(Q_{2N+1}\) in reference coordinates. Let \(D\) be the local discontinuous mass and \(K_j\) pair its basis with \(\partial_j\) of the continuous basis, including the physical volume factor. Then \(G_j=D^{-1}K_j\) represents the exact physical derivative. For continuous \(Z\) and zero-boundary continuous test \(\psi\),
\[
 \sum_T(K_1\psi)^TG_2 Z=\sum_T(K_2\psi)^TG_1 Z .
\]

## Why it works

CHECKED multiplying a derivative by \(\det J\) gives a cofactor times a reference derivative, in \(R\). Thus \(K_j=D G_j\) even under quadrature, and injectivity makes \(D\) positive definite. In the difference, the determinant of two physical gradients times \(\det J\) equals the reference determinant. Its degree fits the smaller exactness space. Integration gives the oriented edge integral of \(\psi\,dZ\), which cancels on shared edges.

## Limits

Sampling alone can miss a mode. On a square the product of degree-\(N+1\) Legendre polynomials has zero gradient at every tensor Gauss node of order \(N+1\). In three dimensions a Jacobian matrix remains in the cross product. The paper gives different spaces and exactness there.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no gap application. Ordinary curl of a gradient vanishes even in Maxwell theory. For covariant derivatives the commutator contains curvature, so imposing zero would discard the desired interaction.
