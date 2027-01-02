---
name: Summing propagated Coulomb defects
does: Bound repeated insertions of a three-dimensional singular profile by a square-root term plus a small linear correction.
use_when: A splitting error repeatedly emits the same rescaled point profile with bounded coefficients.
kind: bound
field: Dispersive PDE and numerical analysis
status: proved
checked: I derived the folded weight bound and evaluated the quadrant integral.
source: https://arxiv.org/pdf/2612.35830v1 §3.1, equations (46)–(83), Lemmas 5–7 and §4 Lemma 11
found: 2026-12-26
---

## Statement

**PROVED.** In \(L^2(\mathbb R^3)\) use unitary Fourier transform, \(A=-\Delta,\ V=-1/|x|,\ R_b=e^{-iA}e^{-ibV}\) and
\[
 \widehat D(\xi)=-4\pi(2\pi)^{-3/2}\int_0^1 s e^{-is|\xi|^2}\,ds .
\]
For \(0<h\le1\), integer \(L\ge1\), complex \(a_j\),
\[
 \left\|\sum_{j=0}^{L-1}a_j R_{\sqrt h}^{L-1-j}D\right\|_2
 \le C\big(\|a\|_{\ell^2}+\sqrt h\, L\|a\|_\infty\big).
\]
Here \(C\) is absolute. In a step of size \(h\) the corresponding physical defect has a unitary dilation and factor \(h^{5/4}\), yielding \(C h^{3/4}(\sqrt{T}+T)\|a\|_\infty\) at \(T=Lh\).

## Why it works

**CHECKED.** For free evolution use \(u=|\xi|^2\). The radial weight \(2\pi\sqrt u|\widehat D(\sqrt u)|^2\) is \(O(\min(\sqrt u,u^{-3/2}))\) by one integration by parts. Sum its translates over positive periods of \(2\pi\), then apply Parseval to the integer phases. The folded weight is bounded.

**PROVED, key integral CHECKED.** Telescope at the first potential insertion. Since \(|e^{-ibV}-1|\le |b|/|x|\), it suffices to bound every free partial sum in \(L^2(dx/|x|^2)\) by \(C\|a\|_\infty\). The kernel of each term integrates \(s(m+s)^{-3/2}\exp(i|x|^2/[4(m+s)])\) in \(0<s<1\). Insert Gaussian damping before squaring. The radial Jacobian cancels, leaving a Fresnel factor at most \(\sqrt{\pi uv/|u-v|}\) for \(u=m+s,v=k+t\). Use \(s/u\le2/(1+u)\) and tile the quadrant. The remaining integral is
\[
 2\int_0^\infty\frac{du}{1+u}\int_0^\infty\frac{dw}{(1+u+w)\sqrt w}=4\pi .
\]
Remove damping by monotone convergence on the original square. Unitarity after insertion costs at most \(L\) such bounds.

## Limits

**ARGUED.** Integer phases, radial dimension and the zero of the amplitude at \(s=0\) matter. This treats one profile. The remainders, lower bound and particle-number dependence need separate arguments.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), direct transfer failed.** Euclidean propagation is positive. On a unit vector of eigenvalue \(e^{-1/L}\), \(L\) positive equal insertions have norm at least \(L/e\). Even after vacuum projection a uniform square-root estimate would need independent control of the low-energy spectral weight of the defect.
