---
name: Radial energy comparison by a spherical superharmonic mean
does: Prevent conformal reparametrization of a cap from increasing subcritical energy.
use_when: The density is radial and the map need not itself be equivariant.
kind: comparison
field: Geometric analysis
status: proved
checked: CHECKED the power, square completion and sign of the radial Laplacian.
source: https://arxiv.org/pdf/2612.36262v1#page=16 PDF p. 16, Appendix, domain cap comparison, case (i)
found: 2026-12-28
---

## Statement

**PROVED, first range.** In the round unit $m$-sphere let $B_R(q)$ be a geodesic ball with $0<R<\pi$. For Lipschitz $v:B_R(q)\to S^N$ with radial Hilbert–Schmidt density $|dv|^p$, $m-1<p<m$, $d=m-p$, $2d\le m-2$, any conformal automorphism $A$ of this ball satisfies
$$\int |d(v\circ A)|^p\le\int |dv|^p.$$
For positive energy equality requires an isometry.

## Why it works

**PROVED.** Change variables to weight the density by $\kappa^d$, where $\kappa$ is the conformal factor of $A^{-1}$. Conjugate the ball to a hemisphere and remove rotations. On the shell of radius $s$ the residual conformal boost with half-rapidity parameter $\rho=\tanh(t/2)$ gives
$$\kappa=\frac{1-\rho^2}{1+(2a-1)\rho^2+2b\rho\theta_1},\quad
a=\frac{1-\cos R\cos s}{\sin^2 R},\quad b=\frac{\sin s}{\sin R},\quad\theta\in S^{m-1}.$$
**CHECKED.** Subtracting $b^2$ from $2a-1$ gives $(\cos s-\cos R)^2/\sin^2 R$. Hence average $\kappa^d$ is at most $(1-\rho^2)^d$ times the spherical average of $|\theta+b\rho e_1|^{-2d}$. That mean is at most one. As a function of the center it is radial superharmonic, maximal at zero since $\Delta |x|^{-2d}=2d(2d+2-m)|x|^{-2d-2}$ away from zero, with a negative point mass at the Newtonian exponent.

## Limits

I used the paper's conformal parametrization and did not check the exceptional three-dimensional range. Without radial density one cannot average the factor alone.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. The Wilson action on a periodic box supplies neither cap automorphisms nor a radial shell density.
