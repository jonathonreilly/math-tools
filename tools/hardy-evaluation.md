---
name: Cancelling a Vandermonde by Hardy space compression
does: Bound mixed forward and reversed evaluation determinants without paying for clustered nodes.
use_when: The near and reciprocal sheets can be related by a bounded analytic multiplier on the disk.
kind: bound
field: Approximation theory
status: proved
checked: CHECKED by Codex for the evaluation identity, reversal norm, jump sign and boundary scales. The global irrationality certificate was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/paper.pdf (§5, interpolating function and finite-dimensional evaluation) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/build/sections/real-place.tex#L105-L317
found: 2026-12-26
---

## Statement

**PROVED** Let \(x_1,\ldots,x_n\) be distinct nonzero real points of \((-1,1)\), \(h\) bounded analytic on the disk with norm at most \(M\). Then
\[
 \left|\det[x_i^{n-1-r}+h(x_i)x_i^r]_{i=1,\ldots,n;\ r=0,\ldots,n-1}\right|
 \le(1+M)^n\prod_{i<j}|x_i-x_j|.
\]
For \(n=48N,\ D=40N-1,\ N\ge1\) integral and \(\sum_i(1-x_i^2)/(1+x_i^2)\le D\), one may prescribe \(h(x_i)=c_i x_i^D\) with \(c_i=1\) on negative and \(-5\) on positive nodes and take \(M=10e^{12}n\).

## Why it works

Put \(Q(z)=\prod_i(1-x_i z)\). The subspace \(v/Q,\ \deg v<n\), of the Hardy space of square-summable Taylor coefficients contains the evaluation kernels \(1/(1-x_i z)\). Projection preserves all sampled values. Compress multiplication by \(h\) to get \(J\), of norm at most \(M\). Reversing the numerator by \(R v=z^{n-1}v(1/z)\) is isometric because \(|Q|\) is even on circle angles. Evaluation of the numerator after \(R+J\) gives precisely the mixed matrix. Take determinants of this composition. The numerator evaluation contributes the Vandermonde exactly and the other factor costs at most \((1+M)^n\).

For the sign jump use \(B=\prod_i(z-x_i)/(1-x_i z)\), \(F=z^D/B\). On the upward segment from \(-i(1+2/n)\) to \(i(1+2/n)\) take the Cauchy integral of \(6F\) with kernel \(dw/(2\pi i(w-z))\). Subtract \(B\) times that integral from the respective \(c_\pm z^D\) in each half-plane. Its left-minus-right jump is \(6F\), cancelling the discontinuity. The zeros of \(B\) keep the values.

**CHECKED** On the diameter the logarithmic slope of each factor at \(iu,\ 0<u\le1\), is at most its slope \((1-x_i^2)/(1+x_i^2)\) at 1, by \(u^2+u^{-2}\ge2\). Thus \(|F|\le1\) there, and at most \(e^2\) on the short extensions. Near \(\pm i\), \(|F'/F|\le4n\) within radius \(1/4\). For circle points within \(1/(10n)\) of the diameter detour the nearby endpoint segment from height \(1-1/n\) to \(1+2/n\) (reflected below) a distance \(1/n\) to the opposite side. This stays within \(3/n\) of the endpoint on the circle, bounds \(|F|\) by \(e^{12}\) there and keeps the path at distance at least \(1/(2n)\). Else use the original segment. The maximum principle gives the claimed generous constant.

## Limits

Distinct real nodes and the reversal isometry matter. Bounded values at nodes alone give no uniform multiplier bound. Opposite signs at arbitrarily close nodes can force arbitrarily large derivatives. The factor is subexponential on the \(n^2\) logarithmic scale only.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), failed as a direct trace estimate. For a finite moment determinant of transfer eigenvalues the cancellation survives collisions. Repeating an excited eigenvalue kills a Vandermonde while increasing trace mass.
- **ARGUED** Irrationality of \(\zeta(5)\), open. Look for a mixed signed moment representation with bounded analytic interpolation and a separate arithmetic nonvanishing argument.
