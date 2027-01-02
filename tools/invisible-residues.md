---
name: Analytic packets annihilating a residue expansion
does: Construct infinitely many rapidly decreasing radial packets invisible to every sampled pole but visible to the original integral.
use_when: A completeness claim replaces a continuous spectral contour by residues without a bound on the receding contour.
kind: counterexample
field: Harmonic analysis
status: proved
checked: CHECKED by hand, sine inversion regularity and remaining Gaussian integral
source: https://arxiv.org/pdf/2612.35730v2 v2 Theorem 3, Eqs. 97–108, PDF pp. 15–16
found: 2026-12-26
---

## Statement

PROVED ([Theorem 3](https://arxiv.org/pdf/2612.35730v2#page=15)). For fixed real \(\delta\) on the unit future hyperboloid \(H^3\), use radial distance \(r\) from rest and
\[
 A(\lambda)=\frac{4\pi}{\lambda}\int_0^\infty \sinh r\,b(r)\sin(\lambda r)\,dr .
\]
There are linearly independent real analytic radial packets decaying with all derivatives faster than any exponential in \(r\), with all positive moments of \(M\cosh r\) finite for fixed \(M>0\), such that \(A(\pm\delta-i(2k+1))=0\) for all integers \(k\ge0\), yet
\[
 \int_{\mathbb R} e^{-i\delta s} b(|s|)\,ds
 =\frac1{8a}\sqrt{\pi/a}\,e^{\pi^2/(4a)}>0 .
\]
Use one packet per \(a>0\), with \(A=e^{-a\lambda^2}(\cosh\pi\lambda+\cosh\pi\delta)\).

## Why it works

CHECKED. Invert by \(b(r)=(2\pi^2\sinh r)^{-1}\int_0^\infty \lambda A(\lambda)\sin(\lambda r)\,d\lambda\). The numerator is odd analytic and a sum of derivatives of shifted Gaussians, so the origin is removable. Distinct Gaussian widths are independent. In Eq. 105 the geodesic integral pairs \(A\) with \(\lambda\sinh(\pi\lambda)/(4\pi(\cosh\pi\lambda+\cosh\pi\delta))\). Cancellation leaves a differentiated Gaussian integral giving the value above. Contour shifts cost \(e^{a|\operatorname{Im}\lambda|^2}\).

## Limits

Fixed external parameters. Compact momentum support changes the uniqueness question (§III D). I did not independently normalize the celestial kernel or verify the later gravitational conclusions. Vanishing sampled residues does not mean a vanishing continuous transform.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED use to challenge a reconstruction from discrete pole data. First ask for a uniform displaced-contour bound. The example does not apply directly to positive Euclidean spectral measures or positive-time moments on a compact spectral interval.
