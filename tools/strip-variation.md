---
name: Transport along the edge of a near-unitary strip
does: Bounds change along one edge by a logarithmic detour into the strip, independently of matrix size.
use_when: Two-sided norm estimates are exponentially accurate over a long window but derivatives at the boundary are expensive.
kind: bound
field: Operator analysis and quantum locality
status: proved
checked: Codex checked the harmonic majorant and derived a linear-in-error variant by a matrix disk transform.
source: https://arxiv.org/pdf/2612.34269 §13.1 Lemma 13.4 proof pp. 44–45, after equation (58)
found: 2026-12-22
---

## Statement

PROVED mechanism — The paper controls a conjugated local unitary using an analytic family and a square-root derivative estimate. CHECKED sharpening of this step — Let \(L\) be an invertible finite complex matrix family on \(0\le\Re z\le1/2\), continuous on the closed strip and holomorphic inside, with \(L,L^{-1}\) bounded. Use the Hilbert operator norm. On both edges suppose
\[
 \log\|L^{\pm1}(z)\|\le C,\qquad
 \log\|L^{\pm1}(z)\|\le\delta\quad (|\Im z|\le w),
\]
where \(C,\delta\ge0,\ w\ge2\). Put \(\eta=\delta+C\cosh(2)/(\cos(1/4)\cosh w)\). Choose \(0<d\le1/4,\ |t|\le1\). If at \(y=0,t\) the horizontal increments satisfy \(\|L(d+iy)-L(iy)\|\le Pd\), then
\[
 \|L(it)-L(0)\|\le 2Pd+
 e^\eta(e^{2\eta}-e^{-2\eta})
 \big[2\log(1/(4d))+4|t|\big].
\]
All constants are independent of dimension. This version is a derivation here. The source uses \(O(\sqrt{\eta})\) in the small-error regime.

## Why it works

PROVED mechanism — Divide scalar matrix elements of either family by the exponential of \(\delta+C\cos(z-1/4)/(\cos(1/4)\cosh w)\). The real part controls both vertical edges and eventually the horizontal ends of expanding rectangles. Use \(C+\epsilon\) and let \(\epsilon\downarrow0\) if needed. Both norms are at most \(e^\eta\) for \(|\Im z|\le2\). Averaging the squared norm of \(L(\cdot)v\) on a circle of radius \(a\) bounds \(a^2\|L'v\|^2\) by \(e^{2\eta}-e^{-2\eta}\) for unit \(v\).

CHECKED improvement — On a disk centered at \(z_0\) in this region put \(c=e^{-2\eta}\), \(K=cL(z_0)^{-1}L(z)\). This is a contraction centered at \(cI\). For \(c<1\), \(W=(K-cI)(I-cK)^{-1}\) is contractive since
\[
 (I-cK)^*(I-cK)-(K-cI)^*(K-cI)=(1-c^2)(I-K^*K)\ge0 .
\]
Cauchy's estimate gives \(\|K'(z_0)\|=(1-c^2)\|W'(z_0)\|\le(1-c^2)/a\). Undo the normalization and take a limit for \(\eta=0\). Go horizontally to real part \(1/4\), vertically by \(it\), then back. Use radii tending to the distance from the nearer edge. Integrating their reciprocals gives the displayed factor. Finally pay the two short horizontal increments.

## Limits

Without the inverse bound \(L(z)=e^{-z}\) meets the upper bound with \(C=\delta=0\) yet varies along the edge. A small strip error cannot cover an arbitrary boundary layer without the increment estimate. The source takes \(d=e^{-w}\) and a polynomial cost \(P\). I did not check its many-body commutator truncations.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED possible substep of the nested recovery test. First check both norms of the **normalized conjugation** on a fixed collar as the representation cutoff grows. A small singular value or a boundary derivative cost larger than the reciprocal detour scale defeats the estimate. Untried.
