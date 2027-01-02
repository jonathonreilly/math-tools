---
name: Gap-free binomial approximation in the energy norm
does: Approximate the gradient of an inverse square root on range inputs with a spectral-gap independent error.
use_when: A sequence of graph generators has small eigenvalues and only form convergence is available.
kind: comparison
field: Geometric analysis
status: proved
checked: Codex checked the multiplier for all spectral values including the kernel.
source: https://hexagonmath.org/2612.09440v1 §2 energy identity and polynomial lemma, §4 singularity at zero
found: 2026-12-29
---

## Statement

**PROVED.** Let \(0\le S\le I\) be self-adjoint on a finite Hilbert space, \(L=a^2(I-S)\), \(a>0\), and \(D^*D=L\). For integer \(m\ge0\) put
\[
 T_m=a^{-1}\sum_{\ell=0}^m 4^{-\ell}\binom{2\ell}{\ell}S^\ell .
\]
Then \(\|DT_m\|\le1\), it kills ker L and
\[
 \|DT_m\sqrt L\,u-Du\|\le a(m+2)^{-1/2}\|u\|.
\]
For vector-valued gradients, taking pointwise lengths preserves these difference bounds with the corresponding \(L^2\) norm. This is the spectral form of the paper's graph lemma with \(S=(I+P)/2\) for a symmetric stochastic P.

## Why it works

**CHECKED.** With coefficients c as above, \(b(s)=\sqrt{1-s}\sum_{\ell\le m}c_\ell s^\ell\) lies in [0,1]. The energy error uses \(\sqrt{1-s}(1-b(s))\), bounded by \(c_{m+1}\) by summing the geometric tail with its largest coefficient. At 1 this error is zero. The ratio \(c_{\ell+1}/c_\ell=(2\ell+1)/(2\ell+2)\) gives the claimed bound by induction.

## Limits

Near 1, b itself need not approach one uniformly. First approximate on a fixed range core and then use contraction. If a grows, require \(m/a^2\to\infty\) for this error to vanish. I did not audit the Poisson sampling theorem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open as a passage-to-the-limit device. Use a fixed physical time shift S and approximate on words already of the form \(\sqrt{I-S}\,u\). Test a scalar eigenvalue s tending to one. Removing the input square root loses uniform control, so the polynomial cannot itself prove a gap.
