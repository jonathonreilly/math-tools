---
name: Relative determinants at a weighted junction
does: Separate a length-independent vertex contribution from exponentially small high-frequency reflections.
use_when: Gaussian fields on intervals share a projected boundary value and their projections need not commute.
kind: comparison
field: Spectral geometry and effective strings
status: proved
checked: Assistant checked the boundary quadratic form and derived a finite-mode tail majorant
source: https://arxiv.org/pdf/2612.36962 Thm 2 pp. 5–6 and Thm 3 eq. (8.6) pp. 13–14, Appendices A and D
found: 2026-12-29
---

## Statement

PROVED (quadratic model, relative part). Take finitely many arms \(a\) of lengths \(L_a>0\), tensions \(\sigma_a>0\), unit directions \(t_a\in\mathbb R^d\), \(d\ge2\), in equilibrium \(\sum\sigma_at_a=0\), not all parallel. Write \(P_a=I-t_at_a^T,\ T=\sum\sigma_aP_a>0\). Each transverse field is fixed to zero at its outer endpoint and to \(P_aw\) at the vertex of mass \(M\ge0\). At Euclidean frequency \(y>0\) set
\[
 B_y=MyI+T,\quad C_y=MyI+\sum_a\sigma_a\coth(yL_a)P_a,\quad f(y)=\log(\det C_y/\det B_y).
\]
After subtracting the decoupled Dirichlet energy and the infinite-arm vertex term the length-dependent energy is \(\int_0^\infty f(y)\,dy/(2\pi)\). With Euclidean circumference \(2\pi R>0\) the corresponding nonzero-mode partition factor is \(\exp(-\sum_{n\ge1}f(n/R))\). The zero-mode stiffness is \(\sum\sigma_aP_a/L_a\).

## Why it works

CHECKED. The minimizing profile is \(P_aw\,\sinh(y(L_a-s))/\sinh(yL_a)\). Its endpoint derivative gives \(yC_y\) after adding vertex inertia. Positive and negative frequencies together contribute one inverse determinant. Since \(B_y\le C_y\le\coth(yL_{\min})B_y\), conjugation gives \(0\le f\le d\log\coth(yL_{\min})\), integrable even at zero. For \(q=e^{-2L_{\min}/R}\) the tail beyond \(N\ge0\) is at most \(2d q^{N+1}/((1-q)(1-q^{N+1}))\) by \(\log(1+x)\le x\).

## Limits

ARGUED. This keeps only the relative Gaussian determinant. I did not certify the absolute zeta normalization, nonlinear terms or a string description of the Wilson measure. The low-frequency portion need not be small.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, open as a subtraction test. Compare finite and infinite half-space response after conditioning on a seam. First require a uniform summable bound on relative eigenvalue shifts including transverse multiplicity and a separate low-mode estimate. A massless mode with frequency proportional to inverse side has \(yL\) fixed and defeats suppression by increasing side alone. No interacting estimate is supplied.
