---
name: Symmetrizing a reciprocal Laplace phase
does: Bound a pair of inverse Laplace kernels by the value at zero imbalance.
use_when: Swapping two nonnegative coefficients of v and its reciprocal leaves a common square-root branch.
kind: bound
field: Complex analysis and heat flow
status: proved
checked: CHECKED by Codex on the convolution normalization, circle weights and sign of the cut
source: https://hexagonmath.org/2612.08297v1 §4, two estimates for the kernel, second lemma
found: 2026-12-26
---

## Statement

PROVED. Fix \(W>0,\ -1<\kappa<1\). For \(|u|\le W\) put
\[
 N(u)=\int_{-\sqrt{W+u}}^{\sqrt{W+u}}
 e^{\kappa(W+u-r^2)/2}\cosh(r\sqrt{W-u})\,dr .
\]
Then \(N(u)+N(-u)\le2N(0)\).

## Why it works

The Laplace transform in time of \(\cosh\sqrt{2(W-u)t}/\sqrt{\pi t}\) is \(v^{-1/2}e^{(W-u)/(2v)}\). Convolve with \(e^{\kappa t}\) and evaluate at \((W+u)/2\). Substituting \(2t=r^2\) gives \(N(u)/\sqrt{2\pi}\). Use the principal square root on a Bromwich line to the right of one. Deform for \(|u|<W\) to the unit circle and both banks of the cut below \(-1\). The pole stays inside the circle. Pairing the two signs, the sum divided by \(2\sqrt{2\pi}\) equals
\[
 \int_{-\pi}^{\pi}\frac{(1-\kappa)\cos(\theta/2)e^{W\cos\theta}\cos(u\sin\theta)}
 {|e^{i\theta}-\kappa|^2}\frac{d\theta}{2\pi}
 -\int_1^\infty\frac{e^{-W(r+1/r)/2}\cosh(u(r-1/r)/2)}
 {\sqrt r(r+\kappa)}\frac{dr}{\pi}.
\]
Both terms are maximized at zero imbalance, including the minus sign. Pass to endpoints by continuity.

## Limits

CHECKED. The real part of \(e^{i\theta/2}/(e^{i\theta}-\kappa)\) gives the displayed circle weight. Upper and lower square roots are opposite imaginary numbers, giving a negative cut correction. When \(|u|>W\) one coefficient changes sign and the comparison is unavailable. I did not verify the separate bounds for that region.

## Tried on

- Yang–Mills (2026-12-26) — No reciprocal pair of phases of this form identified.
- Gaussian entropy inequalities — This eliminates the center separation in one region of the displaced two-component problem.
