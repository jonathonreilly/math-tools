---
name: Compact Fourier approximation with prescribed radial damping
does: Replace an entire decaying mask on the positive orthant by a damped finite-band integral with exponentially weighted error.
use_when: The next induction must multiply many masks, so their bandwidth, variation and pointwise tails all matter.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED here by isolating sufficient growth hypotheses and balancing the two Gaussian tails. Paper-specific polynomial window constants not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-latest-anchor-induction-with-spectrally-compact-masks-for-worst-case-trace-reconstruction-October-5-2026/paper.pdf Shuffle and center-mask transfer, (1)–(4), and Radial compactification, (5)–(6)
found: 2026-12-22
---

## Statement

PROVED · The paper constructs this approximation for its center masks in dimensions one to three. CHECKED · The following sufficient-conditions version isolates the construction. Fix \(1\le l\le3,\ C\ge1,\ 0<\epsilon\le1,\ B\ge1,\ R\ge t>0\). Suppose the entire \(K\) on \(\mathbb C^l\) satisfies, for real \(x,y\),
\[
 |K(x-iy)|\le \exp(C[B+t(\|x\|_1+\|y\|_1)+t^2\|y\|_2^2/B]).
\]
For \(g\ge0\) coordinatewise assume
\[
 |K(g)|e^{\epsilon t\|g\|_1}
 \le \min(1,\exp(CB-t^2\|g\|_2^2/(CB))).
\]
There is a complex measure \(\lambda\) supported in \(\|\xi\|_\infty\le C'R\), with \(\|\lambda\|_{\rm TV}\le\exp(C' RB/t)\), such that
\[
 \left|K(g)-e^{-R\|g\|_1}\int e^{i\xi\cdot g}d\lambda(\xi)\right|
 \le e^{-20B-\epsilon t\|g\|_1}\quad(g\ge0).
\]
Here \(C'\) depends only on \(C,l\). The source gets real Gaussian decay by centering differences with one appended zero. The centered sum of squares is at least \(\|g\|_2^2/(l+1)\) by Cauchy–Schwarz.

## Why it works

CHECKED · Set \(W=HB/t,\ \tau^2=W/R\) with \(H\) a sufficiently large constant depending on \(C,l\). Convolve the indicator of \([-W,W]\) with a centered normal density of variance \(\tau^2\) to make \(U\). Multiplying by \(\prod U(g_i)\) loses at most \(2l e^{-RW/8}\) in weighted norm inside the half box and \(e^{CB-H^2 B/(4C)}\) outside. Choose \(H\) to make the loss at most \(e^{-20B}/2\).

Fourier transform \(J(z)=e^{R\sum z_i}K(z)\prod U(z_i)\) with inversion against \(e^{i\xi\cdot x}d\xi\). Shift to \(x-iy\). Each window is bounded by
\[
 \frac{2W}{\sqrt{2\pi}\tau}\exp\{[y_i^2-(|x_i|-W)_+^2]/(2\tau^2)\}.
\]
Using \((|x_i|-W)_+^2\ge x_i^2/2-W^2\), complete squares in \(x\). Since \(R^2\tau^2=RW\) and \(t^2\tau^2/B\le H\), this gives \(|\widehat J|\le\tau^l\exp(C_1 RW+C_1\|y\|^2/\tau^2-\xi\cdot y)\). Gaussian decay justifies shifting each coordinate. Take \(y=\tau^2\xi/(2C_1)\). The full integral costs \(e^{O(RW)}\) and outside \(C'R\) its absolute tail is at most \(e^{-20B}/2\) for sufficiently large \(C'\). Restrict the transform and restore damping.

## Limits

Only the frequency measure has compact support. Its variation may be enormous. An unweighted approximation error would not sum over unbounded positive gaps. A general nonsmooth cutoff need not permit this contour shift.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct application. For a time-window insertion the first test is whether \(RB/t\) stays bounded in physical units and all estimates survive the signed frequency integral. Repeated use at fixed loss per lattice time fails the cutoff test. Untested.
