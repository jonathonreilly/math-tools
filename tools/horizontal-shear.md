---
name: Horizontal stress tests with a pointwise Schur bound
does: Lower-bound magnetic deviation energy from a single face while eliminating unknown pressure and vertical forcing.
use_when: Stress divergence has nuisance terms orthogonal to tangential solenoidal tests.
kind: bound
field: Magnetohydrostatics
status: proved
checked: CHECKED by Codex by boundary orientation and square completion
source: https://hexagonmath.org/2612.07032v1 §3, Theorems 2A–2B, equations (7)–(11)
found: 2026-12-26
---

## Statement

PROVED, smooth version. In a rectangular box with bottom face \(F\) of outward normal \(-e_z\), take smooth divergence-free \(B,B_0\) with \(B_0\) curl free and \(B_z=B_{0z}\) on \(F\). Suppose \(\operatorname{div}[(BB^T-|B|^2 I/2)/(4\pi)-p I]=f e_z\). Put \(b=B-B_0\). Choose \(w=(-\psi_y,\psi_x,0)\) with \(\psi\in C^2\) and \(w=0\) off the bottom on the boundary. Let \(S=(\nabla w+\nabla w^T)/2,\ A=I+2S\succ0\) on the closed box. Then
\[
 \frac1{8\pi}\int |b|^2\ge
 \frac1{4\pi}\int_F(w\cdot b)B_z-
 \frac1{2\pi}\int(SB_0)^T A^{-1}(SB_0).
\]

## Why it works

CHECKED. The potential field has divergence-free Maxwell stress. Subtract it. Horizontal \(w\) kills the force, zero divergence kills both isotropic terms, and tangency removes their boundary traction. Integration by parts gives the face term as \(-\int(2b^T S B_0+b^T S b)/(4\pi)\). Subtract it from the energy and complete the square with shift \(2A^{-1}SB_0\). A positive block matrix with blocks \(A,SB_0,(SB_0)^T,t\) bounds the integrand by \(t\) and permits optimization over tests.

## Limits

ARGUED. Matching the normal field is essential. The left side is the deviation norm. Calling it a total energy difference requires separate cancellation of the cross term, which may involve the other faces. I did not audit the solar data, the finite-volume relaxation or its noisy boundary assumptions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use for the pressure defect. Removing isotropic contact terms in a stress identity would still leave a lower bound on a quadratic norm without a decay rate.
