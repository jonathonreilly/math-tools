---
name: Analytic continuation from an oversized integer grid
does: Transfer sharp integer particle-count estimates to nearby complex counts at subexponential cost.
use_when: A Fourier imbalance shift varies the dimension of the integral and only its polynomial moments continue.
kind: bound
field: Complex analysis and orthogonal polynomial ensembles
status: proved
checked: Codex checked Taylor truncation and the mesh and complex evaluation losses. The paper's construction of the moment approximant was not audited.
source: 237.03 factorial moments https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-loop-weights-and-planar-nesting-September-26-2026/build/sections/04b_interpolation.tex#L267-L335 · 237.03 integer grid transfer https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-loop-weights-and-planar-nesting-September-26-2026/build/sections/04b_interpolation.tex#L491-L558 · 237.03 imbalance contours https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-loop-weights-and-planar-nesting-September-26-2026/build/sections/04c_exponent.tex#L38-L94
found: 2026-12-22
---

## Statement

**PROVED** Take \(L\to\infty\), integer \(m\ge e^{cL}\), \(c>0\), and \(f\) holomorphic near \(|z_i-m|\le\sqrt m,\ i=1,2\), with \(\sup|f|\le e^{L^C}\). On every integer point there let \(f\) approximate numbers bounded by \(B\ge e^{-L^{b'}}\) to absolute error \(e^{-L^b}\), \(b>b'>0\). Then uniformly for \(|z_i-m|\le L^a\), fixed \(a\), \(|f(z)|\le B e^{o(L)}\). Constants and growth exponents must be uniform in auxiliary parameters.

## Why it works

**CHECKED** Cauchy's estimate with degree \(K\) in each variable leaves \(O(e^{L^C}2^{-K})=o(B)\) on the half polydisk for sufficiently large polynomial \(K\). On the real square of radius \(R=\lfloor\sqrt m/3\rfloor\), a Chebyshev expansion on each coordinate line bounds the derivative by \(O(K^3/R)\) times the polynomial supremum. Rounding a maximizer therefore loses \(o(1)\) relatively. Each tensor coefficient costs at most four times that supremum. Each basis product near the complex center costs \(\exp[O(KL^a/R)]\). The remaining \((K+1)^2\) factor is subexponential.

**PROVED** The paper first approximates the integrand on the actual integer laws. Polynomial tests become banded Jacobi matrices. Expanding tilted Gram determinants and endpoint minors to finite order allows continuation of their entries. Only then substitute the affine counts of the complex imbalance and shift each Fourier alias.

## Limits

An analytic interpolant with the stated growth and accuracy is a separate input. A single diagonal of integer values is insufficient. An added \(\sin(\pi z_1)\) vanishes on the grid but violates the growth condition on the large polydisk.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Representation labels are discrete, but no large two-dimensional window of independent counts with a holomorphic bounded extension is supplied. Test the required growth before any contour shift.
