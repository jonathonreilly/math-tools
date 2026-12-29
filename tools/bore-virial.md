---
name: A divergence-free exterior test for cylindrical pressure
does: Weak equilibrium and a deviatoric stress bound give a logarithmic bound for the integrated axial field energy inside a cylinder.
use_when: A trace component is uncontrolled away from a cylindrical observation region.
kind: bound
field: Magnetostatics
status: proved
checked: CHECKED by Codex by contracting the two strain tensors and integrating the weight
source: https://doi.org/10.5281/zenodo.25656439 §2 and Theorem 1(a), equations (3.1)–(3.3), pp. 4–7
found: 2026-12-26
---

## Statement

PROVED. In R³ with cylindrical coordinates ρ,φ,z let B be divergence-free in L², μ>0, p≥0 in L¹ and σ an integrable symmetric tensor supported on a bounded measurable Ω outside ρ<R, R>0. Assume distributionally
\[
\nabla\cdot[\sigma-pI+(B\otimes B-|B|^2 I/2)/\mu]=0.
\]
If Bφ=0 outside the cylinder and the largest minus smallest eigenvalue of σ is ≤Y on Ω, then
\[
\frac1{\pi R^2}\int_{\rho<R}(p+B_z^2/(2\mu))\,dV+
 \frac1{2\pi\mu}\int_{\rho>R} B_\rho^2/\rho^2\,dV
\le \frac1{2\pi}\int_\Omega Y/\rho^2\,dV.
\]
For constant Y and Ω confined to R≤ρ≤S over axial length L, the right side is at most YL log(S/R).

## Why it works

CHECKED. Use radial velocity ρ/R² inside and 1/ρ outside. It is continuous with bounded weak derivative. Its strain diagonals are (1,1,0)/R² and (−1,1,0)/ρ². Contraction inside gives −(2p+B_z²/μ)/R². Outside the isotropic terms disappear and the structural contribution is (σφφ−σρρ)/ρ². Divide by 2π and use the eigenvalue spread. A smooth large-radius cutoff has an error bounded by a constant times the L¹ stress tail. Mollification justifies the Lipschitz test.

## Limits

A nonzero exterior Bφ subtracts Bφ² from Bρ². No definite sign then follows. The paper's separate Fourier–Bessel peak estimate and engineering examples were not verified. This is a mathematical integral constraint.

## Tried on

- Yang–Mills (2026-12-26), CHECKED obstruction. For a periodic displacement the integral of its divergence is zero. A one-signed core divergence with a divergence-free exterior cannot carry this identity over to a torus. A second region of opposite sign would need its own estimate. No single-core route.
