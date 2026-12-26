---
name: Hidden volume exponent from a logarithmic Hessian
does: Recover the total transverse scaling power at a critical branch without parametrizing each compressed direction.
use_when: Leading monomials cancel and the original coordinate orders miss a shrinking neighborhood.
kind: multiscale
field: Asymptotic analysis of Feynman integrals
status: proved
checked: CHECKED by hand here, determinant transformation including the criticality term and a one-dimensional pinch.
source: https://arxiv.org/pdf/2612.39906 §5.2, equations (5.6)–(5.7), Proposition 3, and §7
found: 2026-12-26
---

## Statement

**PROVED, local form.** Consider \(x^\nu G(x,\lambda)^{-d/2}\prod_i d\log x_i\) in positive variables as \(\lambda\downarrow0\), using a smooth local logarithm where \(G\ne0\). On a critical branch of \(\Phi=\nu\cdot\log x-(d/2)\log G\), let \(x_i^*\sim c_i\lambda^{u_i}\), \(G^*\sim c_0\lambda^h\), all leading coefficients nonzero. Put \(M=D^2_{\log x}\Phi|_*\). Suppose a local region chart \(z\mapsto\log x\) has nonsingular Jacobian for positive \(\lambda\), with leading determinant of constant order in \(z\) times \(\lambda^v\) (nonzero at the limiting point). After removing the leading scalar, assume a smooth nonzero leading integrand factor there and a finite invertible limiting log Hessian in \(z\). Then the formal leading power including measure is
\[
 e=u\cdot\nu-dh/2-\tfrac12\operatorname{ord}_\lambda\det M .
\]
Here order means the exponent of the first nonzero power. No assertion about the integrated coefficient is needed.

## Why it works

**CHECKED.** With \(J=D_z\log x\), stationarity kills all second derivatives of the coordinate map in the chain rule. The transformed Hessian is \(J^tMJ\), so \(2v+\operatorname{ord}\det M=0\). For \(G=(x-1)^2+\lambda,\ \nu=0,\ d>0\), \(M=-d/\lambda\) at \(1\). The missing \(1/2\) agrees with \(x=1+\sqrt\lambda\,z\).

## Limits

**ARGUED.** A quartic flat direction can give an identically singular Hessian. Multiple branches, contour accessibility, convergence and cancellation of the leading integral need separate work. I did not check the example scan or assume Conjecture 1.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, untested diagnostic.** Remove gauge directions and compare determinant powers between the two boxes along flat connections. First test central holonomy, where the stabilizer jumps. A residual zero mode invalidates this chart. Even regular powers say nothing about the required finite remainder.
- **Completeness of the method of regions (2026-12-26), ARGUED.** Compare the order above with the powers in a resolution of the same singularity. A critical branch with no contributing contour, or several charts giving the same leading power, prevents counting regions by determinants alone. See the formulation after (2.12).
