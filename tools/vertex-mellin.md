---
name: Radial Mellin constraints by half-edge
does: Separate scalar masses from angular integration by assigning one Mellin variable to each end of a propagator.
use_when: Radial propagators factor through Bessel functions and the remaining angular integral is expensive to repeat.
kind: multiscale
field: Celestial amplitudes
status: proved
checked: Codex checked the two Bessel normalizations, the delta factor and the contour threshold.
source: https://arxiv.org/pdf/2612.41109v1 §§2.2–2.3 and 2.6–2.7, (2.29)–(2.33), (2.54)–(2.68), PDF pp. 14–21
found: 2026-12-26
---

## Statement

PROVED (radial rule). For a positive integer $d$, in $(d+2)$-dimensional Minkowski space consider scalar nonderivative vertices, with radius $R=\sqrt{|X^2|}$ and fixed unit direction off the light cone. Use the paper's separated angular representation. At an internal line of mass $M>0$ and common real spectral parameter $\nu$ expand the radial density $2(z_Xz_Y)^{-d/2}K_{i\nu}(Mz_X)K_{i\nu}(Mz_Y)$ in $z_X^{-d/2-2s}z_Y^{-d/2-2s'}$, using measure $ds\,ds'/(2\pi i)^2$. Its weight is
\[
\tfrac12(M/2)^{-2(s+s')}\Gamma(s+i\nu/2)\Gamma(s-i\nu/2)\Gamma(s'+i\nu/2)\Gamma(s'-i\nu/2).
\]
Here $z=R$ on a spacelike slice and $z=iR$ as a boundary value on timelike slices. Use separate vertical contours with positive real parts. For a massive external scalar of dimension $\Delta$, $\alpha=(\Delta-d/2)/2$, the mass-dependent factor is $(m/2)^{-2(s+\alpha)}\Gamma(s+\alpha)\Gamma(s-\alpha)$ with $\Re s>|\Re\alpha|$. Keep angular factors and sheet phases separately.

Each vertex with $n$ incident ends requires $\sum s_i=\kappa_n=1-(n-2)d/4$, with a factor $1/2$ on eliminating one variable. Initial massive contours exist at that vertex iff $\kappa_n>\sum_{\rm external}|\Re\alpha_i|$. For a massless external leg in $0<\Re\Delta<d/2$ take the residue at $s=-\alpha$, retaining $\Gamma(-2\alpha)$ and substituting that $s$ in the constraint.

## Why it works

CHECKED. The Mellin integral of $K_\lambda(MR)$ at exponent $2s$ is $(M/2)^{-2s}\Gamma(s+\lambda/2)\Gamma(s-\lambda/2)/4$. Inverting in $s$ doubles this for each end, giving $2(1/2)^2=1/2$. With measure $R^{d+1}dR$, setting $u=\log R$ cancels the real powers precisely on the constraint. The remaining Fourier integral is $\pi\delta(\sum\Im s_i)$, giving $1/2$ against $d\Im s/(2\pi)$. Separate endpoint variables make the real-part budget local.

## Limits

This is a distributional identity on Mellin contours, for example after testing the imaginary parts against Schwartz functions. Analytic continuation can pick up residues. On the principal series a second small-mass branch need not decay. I did not check the scattering sheet monodromies, full block expansions or any interchange in loop diagrams.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct gap use seen. At a four-leg vertex in four spacetime dimensions $d=2$ and the real-part budget is zero even on the principal series. A naive absolute contour estimate fails before including gauge numerators. Scalar pole locations alone would give no full-phase gap.
