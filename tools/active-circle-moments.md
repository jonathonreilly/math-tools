---
name: From a negative Toeplitz moment to strict minimax improvement
does: Find the first improving polynomial by testing a moment recurrence on the active circle of a linear estimator.
use_when: Worst cases form a circle and Chebyshev perturbations couple adjacent Fourier modes.
kind: construction
field: Minimax estimation
status: proved
checked: CHECKED by Codex · checked the first-variation sign, the determinant elimination and the conversion of a negative direction
source: https://hexagonmath.org/2612.09590v1 · §§2 and 4, maximizing circle and moment determinant, ordinary-mean certificate in the appendix
found: 2026-12-29
---

## Statement

PROVED. From \(x^2+y^2+z^2\le2\) one sees the identity and value of \(x\) or \(y\) equiprobably and estimates \(x+y+bz\) under expected squared error, taking the worst point. Let \(0<b^2<2,\ c=b^2/2,\ \delta=\arctan c,\ \phi=\pi/4-\delta\). The linear rule \((1+c)v\) has risk \((1+c)^2\). Put \(\sigma_k=\cos(2k\phi)\sin(2(k+1)\phi)\). If \(\sigma_k>0\) for \(0\le k<n,\ n\ge1\), this pair is uniquely optimal among polynomial pairs through degree \(2n\). If also \(\sigma_n<0\), a single polynomial of degree \(2n+1\) on both draws strictly improves it.

## Why it works

Symmetrize a correction over sign and exchange to an odd \(f\). On the maximizing circle \(s=\cos\theta,t=\sin\theta,\ x=s+t\tan\phi,\ y=-s+t\tan\phi,\ z=2bt/(1+c)\), its first variation up to a positive factor is \(Vf=((s-t)f(x)+(-s-t)f(y))/2\). For \(q_j(v)=T_j(v\cos\phi)\), \(e_k=\cos(2k\theta),\ \alpha_k=2k\phi-\delta\),
\[
 \sqrt2 Vq_{2k+1}=\cos\alpha_k e_{k+1}-\sin\alpha_k e_k .
\]
Define \(C_0=1,\ C_{k+1}=C_k\tan\alpha_k\). PROVED. The determinant of \((C_{|i-j|})_{0\le i,j\le n}\) is \(\prod_{k<n}(\sigma_k/\cos^2\alpha_k)^{n-k}\) when defined. The source clears denominators with sine/cosine products and eliminates consecutive columns from right to left. Positive definiteness allows positive cosine quadrature charging any prescribed angle (subtract a small atom before representing the remainder). Thus a nonpositive variation vanishes everywhere and the quadratic loss forces both corrections to vanish.

CHECKED. At the first negative pivot take a negative vector \(w\) of the enlarged matrix with value \(A<0\). Then \(-\sum w_iw_j(e_{|i-j|}-C_{|i-j|})=A-|\sum w_j e^{2ij\theta}|^2<0\). The recurrence realizes each centered mode as a variation. Compactness transfers strict gain to the ball for small amplitudes.

CHECKED example from the appendix. At \(b=1\) put \(w=s^2,\ A_j=3^j V(v^j)\) for odd \(j\). Then \(A_1=4w-1,\ A_3=44w^2-16w-1\) and
\(A_{j+4}=(2+16w)A_{j+2}-(10w-1)^2 A_j\) from the roots \(9x^2,9y^2\). Thus
\[
 V(1719v-19305v^3+56862v^5-41553v^7)
 =-73-2204(2w^2-w)^2 .
\]
Both sides have degree at most four in \(w\). [Lean](../work/2026-12-27/b04/Checks.lean) checks the cleared differences at five distinct points and a dual quadrature. Masses \(567/1364,2888/5115,13/660\) at \(0,31/76,1\) have first three moments \(1/4,5/44,97/1672\), annihilating \(A_1,A_3,A_5\) since \(A_5=304w^3+12w^2-72w-1\). Randomize both signs of \(s,t\) equally and independently. Even variations cancel by simultaneous negation. Symmetrization and the nonnegative square term then exclude a strict improvement through degree six.

## Limits

If \(\cos\alpha_n=0\), the last wave supplies \(e_n\) directly and \(C_n\ne0\) by previous strict pivots, so subtraction yields a negative constant. A zero pivot instead needs a separate analysis. I did not check all resonant grids or quantitative gains.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use for the gap. A negative direction on a truncated set of states gives no uniform improvement unless the complete maximizing set and slack away from it are controlled.
