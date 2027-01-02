---
name: Detecting artificial Fourier tails from normalization
does: Compute exterior Fourier tails from moments of a compactly supported amplitude before interpreting decay.
use_when: A reconstructed spectrum depends on division by momentum or energy factors.
kind: counterexample
field: Perturbative QCD
status: proved
checked: I computed both tails by convolution, conditional on the input support.
source: https://arxiv.org/pdf/2612.35849v1 §4, pp. 25–26, (47)–(48)
found: 2026-12-26
---

## Statement

**PROVED** for the elementary kernels, **CHECKED** here for a finite complex measure \(d\mu\) on \([-1,1]\). Put \(A(\nu)=\int e^{-iy\nu}\,d\mu(y)\), \(F[B](x)=\int e^{ix\nu}B(\nu)\,d\nu/(2\pi)\) distributionally. For \(|x|>1,\ \sigma=\mathrm{sgn}(x),\ a>0\),
\[
 F[A\,\mathrm{pv}(1/\nu)](x)=\tfrac i2\sigma A(0),\qquad
 F[A\nu/(\nu^2+a^2)](x)=\tfrac i2\sigma e^{-a|x|} A(i\sigma a).
\]
Thus the second operation preserves support exactly when both complex moments vanish. For a sum with the same pole pair test the combined residues first.

## Why it works

**CHECKED.** The principal value kernel has derivative \(i\delta_0\) after transformation and is odd. For the second kernel differentiate \(e^{-a|x|}/(2a)\) and divide by \(i\). Convolution with \(\mu\) has fixed sign of \(x-y\) outside the support, and \(|x-y|=|x|-\sigma y\). This proves the formulas without a loop integral.

## Limits

**CITED.** The input support of the physical invariant amplitudes relies on spectral arguments. The calculation assumes the stated principal value prescription. Adding a delta at zero changes the exterior. Other singularities require their own kernels.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), negative control worked.** A point mass at zero has \(A=1\). Its normalized transform has arbitrary decay scale \(a\). Remove denominators before interpreting a component's tail as spectral information. No estimate of the torus partition function follows.
