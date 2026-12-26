---
name: Lift two exceptional modes of a spherical energy
does: Turn a quadratic form indefinite between consecutive angular eigenvalues into a nonnegative slice cost with a strictly positive perturbation.
use_when: A cylindrical energy estimate can use averaged angular positivity and a controlled longitudinal flux.
kind: rigidity
field: Elliptic regularity
status: proved
checked: Codex recomputed the determinant and the two-pass cutoff argument. Pointwise PDE coercivity not audited.
source: https://arxiv.org/pdf/2612.41220v1, §§5–6, pp. 25–28 and 31–34, (5.1)–(5.2), Lemmas 5.1–5.3
found: 2026-12-26
---

## Statement

PROVED. For real \(f\) and tangent field \(g\) of class \(H^1\) on the unit \(S^3\), write \(d=\operatorname{div}_S g\) and
\[
P_\kappa=|\nabla_S f|^2+d^2+12f^2+10fd+2|g|^2
+\kappa(35f^2/12+fd/2-3|g|^2/8).
\]
There is \(\kappa_0>1\) such that \(\int P_\kappa\ge0\) for \(0\le\kappa\le\kappa_0\), strictly for nonzero data and \(\kappa>0\).

For a cylinder \(\mathbb R\times S^3\) suppose these data are given on almost every slice with \(P_\kappa\) locally integrable. Let \(E\ge0\) have uniformly bounded integrals on unit strips. If \(P_\kappa+\operatorname{div}J\le-cE,\ |J|\le CE,\ c>0\) distributionally for cylinder volume, then \(E=0\) almost everywhere.

## Why it works

Test a normalized harmonic \(\psi\) of eigenvalue \(\lambda=j(j+2)>0\) with \(f=A\psi,\ g=B\nabla\psi/\sqrt\lambda\). The diagonal is \((\lambda+12+35\kappa/12,\lambda+2-3\kappa/8)\), off-diagonal \(-(5+\kappa/4)\sqrt\lambda\). The constant and divergence-free parts have nonnegative costs. CHECKED the determinant starts at \((\lambda-3)(\lambda-8)\). At one it increases by \((23-2\lambda)/96\), positive at both roots with the new determinant increasing above eight. Continuity at these two modes and the derivative at eight buys a little more than one. Interpolate matrices, not determinants.

Integrate against a nonnegative longitudinal cutoff equal to one on \([-R,R]\), vanishing outside \([-R-1,R+1]\), derivative bounded by two. The central energy is at most \(2C/c\) times the two end-strip energies. This first gives finite total energy and then zero as the ends escape.

## Limits

The actual spectrum matters. A continuous frequency in (3,8) breaks the unperturbed sign. The paper constructs the flux using divergence cancellations in (5.4) and completes squares in six variables. I did not verify those final forms. Requiring the signed inequality is a substantive hypothesis.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, worth a restricted test. For class functions on SU(2) the unit three-sphere has the same discrete eigenvalues. Check how Haar integration, gauge projection and a nonconstant Wilson weight change the two-mode estimate. A one-link obstruction is given in coverage. The actual flux and cutoff control remain open.
