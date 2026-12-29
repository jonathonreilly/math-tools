---
name: A positive seam with a zero at the fastest return
does: Match a complex half-line impedance with four real hoppings and suppress the leading cubic stationary-phase term.
use_when: A boundary trace is dominated by one extremal group velocity and an interface can be adjusted locally.
kind: construction
field: Jacobi operators
status: proved
checked: CHECKED by Codex by hand for the matching iterates, simple zero and cubic scaling. No full contour audit.
source: https://doi.org/10.5281/zenodo.25657528 §6, pp. 5–7, especially §§6.0.0.2–3
found: 2026-12-26
---

## Statement

PROVED. On sites \(1,2,\ldots\) use a real symmetric tridiagonal matrix with zero diagonal and positive bonds between consecutive sites. Reference A repeats \(a,b\) with \(0<a<b\). Keep its first 2L bonds, then put \(r,e,e,r\), \(e=\sqrt{b^2-a^2},\ r=\sqrt{ae}\), and continue with \(b,a,b,a,\dots\) to form B. Write \(R_H(t)=\langle\delta_1,e^{-itH}\delta_1\rangle\). For \(t=2L/a+\sigma L^{1/3},\ k_*=\arccos(-a/b)\), uniformly for σ on compact sets,
\[
 R_A(t)-R_B(t)=L^{-2/3}\operatorname{Ai}'(-a\sigma)
 \Re[-i C_1 e^{i(2Lk_*+te)}]+O(L^{-1}),
 \qquad C_1=(4a^3/e)((e+ia)/b^2)^2 .
\]

## Why it works

CHECKED. At energy \(e+i0\) the reversed and reference diagonal resolvents are \(-i/a\) and \(f=(e-ia)/b^2\). Apply \(w\mapsto(z-h^2 w)^{-1}\) from the right for the four h. The outputs are \((1-i)/(2e),(1-i)/e,-i/e,f\). The derivative evolves by \(-w_{\rm new}^2(1-h^2 w')\). Starting at \(1/a^2\) gives \(-2ia f^2/e\), whereas the reference derivative vanishes. Hence the reflection numerator has a simple zero. In the phase \(2Lk+t\sqrt{a^2+b^2+2ab\cos k}\), at \(k_*\) the energy derivatives are \(-a,0,a\). Rescaling \(k-k_*=L^{-1/3}v\) leaves \(v^3/3-a\sigma v\) beyond the carrier. The linear zero gives the second factor \(L^{-1/3}\) and differentiates the Airy integral.

## Limits

The paper isolates first return on a shifted contour and bounds the rest, including isolated spectrum. I did not independently bound these errors. This is a node at one energy, with a rapidly oscillating carrier. No uniform pointwise lower bound follows.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct application. Suppression of a return matrix element by tuning can coexist with unchanged bulk spectrum. It cannot certify a mass gap.
