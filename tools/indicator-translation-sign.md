---
name: Certifying signed Fourier averages by symmetric differences
does: Test a signed multiplier on indicators using a positive mixture of translation triangle inequalities.
use_when: The frequency weight changes sign but data are sets or cuts and there is a positive cosine representation.
kind: bound
field: Fourier analysis
status: proved
checked: CHECKED by Codex · rederived the positive mixture and the obstruction for smooth data
source: https://hexagonmath.org/2612.09598v1 · §6, reduction and positive measure for the section estimate, with scalar comparison in §7
found: 2026-12-29
---

## Statement

PROVED (the positive-measure step). Let \(D\subset\mathbb R^m,\ m\ge1\) be measurable of finite measure, \(\chi=1_D\), \(\nu\) a finite positive measure and \(g(\xi)=\int\cos(z\cdot\xi)d\nu(z)\). Then
\[
 \int |\widehat\chi(\xi)|^2
 [g(0)+g(\xi)-g(\xi/2)-\int_0^1g(t\xi)\,dt]\,\frac{d\xi}{(2\pi)^m}\ge0
\]
for the unnormalized Fourier transform with phase \(-x\cdot\xi\). Strict pointwise improvement of the bracket off zero by a bounded multiplier gives strict positivity for \(|D|>0\).

## Why it works

CHECKED. The contribution of \(1-\cos(z\cdot\xi)\) is \(A(z)=|D\triangle(D+z)|/2\), by Plancherel and \(|\chi-\chi'|^2=|\chi-\chi'|\). Subadditivity gives both \(A(z/2)\ge A(z)/2\) and \(\int_0^1 A(tz)dt\ge A(z)/2\). Integrate their sum minus \(A(z)\). PROVED. To find the measure the paper autocorrelates \((1-|\xi|^2)_+\) and integrates over lines. With \(k=\sqrt{1-|y|^2}\), the change from a section weight \(k^5\) to \(k^3\) on a profile \(\psi(u/k)\) replaces the integral \(\Psi(u)\) by \(\Psi(u)+(m-1)\int_0^1 t^4\Psi(u/t)dt\), still a positive mixture by transverse integration by parts.

## Limits

I did not check the long scalar majorization in §7. CHECKED. For smooth nonconstant compactly supported data, \(A(z)=\|\chi-\chi(\cdot-z)\|_2^2/2\) is quadratic to leading order in a direction with nonzero derivative, giving coefficient \(1/4+1/3-1=-5/12\). The assertion for arbitrary data fails.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Failed for smooth Wilson densities by the same small-translation test along a nontrivial one-parameter subgroup with Haar measure. Thresholding and integrating cuts controls an \(L^1\) distance. A quadratic trace estimate would require another comparison uniform in the cutoff.
- Pólya’s conjecture (2026-12-29) · ARGUED. Look for the same positive mixture for a count rather than a half-order mean. Open here.
