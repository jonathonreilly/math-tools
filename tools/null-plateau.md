---
name: A positive plateau with prescribed spectral zeros
does: Keep a nonnegative smooth function exactly one near zero while its balanced Fourier transform vanishes at every critical-line zeta zero.
use_when: A common majorant must be flat on a whole test interval, and spectral leakage would be charged once per layer.
kind: construction
field: Harmonic analysis and arithmetic geometry
status: proved
checked: Codex checked the corner sum, Mellin continuation, flat interval, smoothing and the telescoping argument under the cited slope bounds. No claim about the locations of zeta zeros is required.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L3199-L3389 (General BSD, §§5.5–5.6, uniform layer bound and explicit two-tent example)
found: 2026-12-27
---

## Statement

**PROVED** as an explicit alternative in general BSD. There exists \(p\in C^\infty(\mathbb R)\), nonnegative, equal to one on a neighborhood of zero, vanishing for sufficiently large positive \(t\), with every derivative \(O(e^t)\) as \(t\to-\infty\), such that
\[
 \int_{\mathbb R}p(t)e^{zt}\,dt=0
\]
at every nontrivial zero \(z\) of \(\zeta\), with at least its multiplicity. In particular the Fourier transform of \(e^{t/2}p(t)\) vanishes at critical-line zero ordinates. This is an explicit scalar construction. It does not require any Riemann hypothesis.

## Why it works

**CHECKED.** Write \(\{x\}\) for the fractional part, \(r(x)=(1/4-|\{x\}-1/2|)_+/x\). On \([1/4,3/8]\) we have \(3r(x)=3-3/(4x)\) and \(2r(2x)=3/(4x)-2\). Thus \(p_0(t)=3r(e^{-t}/3)+2r(2e^{-t}/3)\) is one on \([\log(8/9),\log(4/3)]\).

The slopes of \(xr(x)\) jump by \(+1\) at odd quarters and \(-2\) at odd halves. Integrating twice by parts, initially for \(\Re z>1\), gives
\[
 z(z+1)\int_0^\infty r(x)x^{-z}\frac{dx}{x}
 =(4^z-2\cdot2^z)(1-2^{-z})\zeta(z).
\]
The integral continues to \(\Re z>-1\) by absolute convergence there. The transform of \(p_0\) is this integral times \(3^{-z}(3+2\cdot2^z)\). Convolve in \(t\) with any smooth probability density supported in \([-\eta,\eta]\), \(0<\eta<\log(9/8)\). This shrinks the flat interval at each end by at most \(\eta\), puts all derivatives on the mollifier and multiplies the transform by an entire function. Differentiating under the integral preserves the stated multiplicities.

**PROVED** the point of a common plateau in §5.5 is to charge one energy across arbitrarily many layers. For a profile \(0\le P\le F\) with \(F=P\) wherever \(P>0\), the exact identity \(\max(sF,tP)=sF+(t-s)P\) for \(0\le s<t\le1\) makes the comparison onto each layer surjective in rank. If layer costs obey \(C_{s,t}\le D_t-D_s+b_s(t-s)\mu(P)\) and \(0\le b_s\le B\), summing costs only \(D_1-D_0+B\mu(P)\), regardless of the partition mesh. **CITED** Synthetic I supplies positivity interpolation, semistability and the degree formula needed for these inequalities. The paper's main proof uses that more general interpolation on the other half-line. The two tents give a separate explicit construction at the trivial group level.

## Limits

Changing scale by stretching \(t\) moves the zeros. Smoothing over too wide a support loses exact flatness. A positive integrable weight has nonzero mass at zero frequency. It cannot annihilate a positive real Laplace mode in its convergence strip.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed for physical heat modes.** A flat common majorant could control the sum of block losses in a scale partition. An attempt to erase \(e^{-Et}\) by a positive weight fails already on a single real energy. For an oscillatory alternative first identify a common frequency divisor and a telescoping comparison independent of the number of layers.
- **ARGUED · Weil positivity criterion, untested.** Use translated positive majorants with exactly zero samples on the critical line. The transform also vanishes at hypothetical off-line zeros, so this window alone could not detect one.
