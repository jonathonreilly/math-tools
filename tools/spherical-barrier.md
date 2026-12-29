---
name: From upper supports to a sharp spherical minimum
does: Forces a strictly positive global floor from arbitrarily accurate local upper supports for a continuous function on the sphere.
use_when: A graph is continuous but only smooth touching surfaces carry the differential estimate.
kind: local-to-global
field: Geometric analysis
status: proved
checked: CHECKED by Codex by hand for the circle average argument, Green function normalization and strictness. Geometric hypotheses not verified for the wave families.
source: https://doi.org/10.5281/zenodo.25644145 §3 pp. 16–19, Lemmas 3.1–3.5 and Proposition 3.3, application §4 pp. 20–22
found: 2026-12-28
---

## Statement

**PROVED.** On the unit round $S^2$ let $\rho$ be continuous. For every $x$ and $\epsilon>0$ suppose a local $C^2$ function $\psi\ge\rho$ touches at $x$ and $(1-\Delta)\psi(x)\ge-\epsilon$, with $\Delta=\operatorname{div}\nabla$. Then $(1-\Delta)\rho$ is a finite positive measure. Either $\rho=0$ or
$$
\frac{\pi}{\cosh(\sqrt3\pi/2)}\langle\rho\rangle<\min\rho\le\langle\rho\rangle,\qquad
\langle\rho\rangle=(4\pi)^{-1}\int\rho .
$$
The lower coefficient is optimal.

## Why it works

**CHECKED.** On a small round disk compare to the $(1-\Delta)$-harmonic extension of boundary data below $\rho$. At a positive interior maximum of extension minus $\rho$, replace $\rho$ by its upper support. This keeps the maximum and forces its value to be at most $\epsilon$. Radial averaging thus gives $A_s\rho\le f(\sin^2(s/2))\rho$ for the circle average of radius $s$, where $f(z)=\sum a_nz^n$, $a_0=1$ and $(n+1)^2a_{n+1}=(n^2+n+1)a_n$. Move $A_s$ to a smooth nonnegative test and compare the $s^2/4$ coefficients to get the distributional inequality.

The inverse kernel at distance $\chi$ is $c f(\cos^2(\chi/2))/(4\pi)$ with $c=\pi/\cosh(\sqrt3\pi/2)$. Factoring the recurrence and using the gamma reflection formula gives $na_n\to1/c$ and hence the unit logarithmic flux at zero. Positivity of coefficients gives the unique minimum at the antipode. Integrate against the positive measure, first truncating the kernel to pass to a minimum point. Equality requires a point mass, impossible for a continuous potential. Smooth concentrations approach the constant by testing at the opposite pole.

## Limits

**PROVED.** A complete null generator gives supports by cutting the past cones of successively later points and applying the focusing inequality. Without smoothness, the flux density alone may miss singular measure (Proposition 4.7). **ARGUED.** In other geometries one must recompute the inverse kernel minimum.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** For a single adjoint direction the orbit is a sphere. Check whether an actual positive resolvent controls the conditioned response and whether its minimum relative to its mean survives products. Tensoring a fixed loss across links destroys uniformity.
