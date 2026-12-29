---
name: Disjoint stationary points for quadratic sampling
does: Transfer a torus polynomial to a bounded coefficient sequence while preserving energy and controlling its Fourier maximum.
use_when: The ratio of each coefficient to the square root of its allotted arc length is small.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, zero curvature difference and the single-alias condition
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Asymptotically-minimal-maxima-of-real-Littlewood-polynomials-September-23-2026/paper.pdf §5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nearly-minimal-maxima-and-positive-minima-of-Littlewood-polynomials-October-5-2026/littlewood-lower-envelope.pdf §4
found: 2026-12-26
---

## Statement

**PROVED** Let real \(F=\sum_{a\in A}c_a e(a\cdot y)\), \(e(x)=\exp(2\pi ix)\), on \(\mathbb T^m\) have finite symmetric integer frequency set, \(\|F\|_\infty\le1\), and \(\lambda_a=a\cdot v\ne0\) for a real vector \(v\). Fix \(H\) and \(\theta_h\) such that the closed arcs centered at \(a\cdot\theta_h\) of length \(|\lambda_a|/H<1\) are all disjoint. Take smooth \(0\le\chi_h\le1\) compactly supported in \(((h-1)/H,h/H)\), midpoint \(x_h\). For \(0\le j<N\) define
\[
 X_j=\sum_{h=1}^H\chi_h(j/N)F(j\theta_h+Nv(j/N-x_h)^2/2).
\]
Then \(|X_j|\le1,\ N^{-1}\sum X_j^2\to\|F\|_2^2\sum_h\int\chi_h^2\) and
\[
 N^{-1/2}\sup_t\left|\sum_j X_j e(jt)\right|
 \le\max_a |c_a|/\sqrt{|\lambda_a|}+o(1).
\]

## Why it works

**CHECKED** Poisson summation in \(j/N\) puts the critical point of alias \(\ell\) at \(x_h+(\ell-t-a\cdot\theta_h)/\lambda_a\). Support forces \(-t\) into its packed arc and allows one integer there. Quadratic stationary phase contributes \(\chi_h\) at that point divided by \(\sqrt{|\lambda_a|}\) up to phase. Distant aliases sum by repeated integration by parts. In the energy calculation the diagonal is a Riemann sum. Different curvatures give normalized cross terms \(O(N^{-1/2})\). Equal curvatures still have distinct centers, so summation by parts against a bounded geometric partial sum gives \(O(N^{-1})\).

## Limits

**ARGUED** Fix all data before sending \(N\) to infinity. Close centers make the geometric bound large. The construction can leave zeros in the angle profile. See [signed-arc-packing](signed-arc-packing.md) for centers and [gap-chirps](gap-chirps.md) for repair. The uniform remainder was not separately proved here.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. The disjointness controls linear oscillatory superpositions, with no lower bound on a partition sum.
