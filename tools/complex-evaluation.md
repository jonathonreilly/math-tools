---
name: Sectorial moment comparison at an imaginary point
does: Estimate an oscillatory inverse moment pairing by a positive polynomial evaluation norm.
use_when: Coalescing spectral sites make a Cauchy inverse ill-conditioned while its evaluation vectors coalesce too.
kind: comparison
field: Orthogonal polynomials and transfer matrices
status: proved
checked: Codex checked the Loewner bounds and positive coefficient convolution. The finite orbit reduction is accepted from the paper.
source: 237.08 endpoint sum and Cauchy reduction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Disk-transfer-representations-and-confined-bridge-mass-September-26-2026/build/sections/boundary.tex#L458-L505 · 237.08 size of the deficit https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Disk-transfer-representations-and-confined-bridge-mass-September-26-2026/build/sections/boundary.tex#L557-L627
found: 2026-12-22
---

## Statement

**PROVED** (comparison used in the homogeneous limit). Let \(M\) be the monomial moment matrix of degrees \(0,\ldots,N-1\) with complex density \(g+ij\) on \(\mathbb R\), \(g,j\) real, \(g(t)\asymp1/\cosh(3\pi t/8)\), \(|j|\le K g\), with comparison constants independent of \(N\). Put \(w_m=i^m\). Then
\[
 \Re(w^*M^{-1}w)\asymp N^{3/4}.
\]
In 237.08 the total missing boundary flux equals twice this pairing divided by \(N\).

## Why it works

**CHECKED** Write \(M=G^{1/2}(I+iA)G^{1/2}\), with \(G=\Re M\) positive, \(A=A^*\), \(\|A\|\le K\). The Hermitian part of the inverse of \(I+iA\) lies between \(I/(1+K^2)\) and \(I\). The extremal polynomial characterization of \(w^*G^{-1}w\) replaces the weight by its comparison measure, moving evaluation to \(\pm3i/8\) after rescaling.

**CITED** The Meixner–Pollaczek generating function is \((1+z^2)^{-1/2}e^{2v\arctan z}\). **PROVED** Pairing two copies against \(dv/\cosh(\pi v)\) gives \(1/(1-zz')\), hence orthonormal coefficients. **CHECKED** At \(v=3i/8,\ z=-iy\) the function is \((1-y)^{-3/4}(1-y^2)^{-1/8}\). Its positive convolution has size \((m+1)^{-1/8}\) by splitting the index at \(m/4\). Sum its squares to \(N-1\).

**PROVED** In the strip calculation the finite permutation orbit turns the endpoint sum into a scalar by telescoping transport equations. Change bases by divided differences on the matrix **and both vectors** before letting the sites merge.

## Limits

A growing sector angle costs \(1+K^2\). Positivity of the real part alone does not bound the inverse pairing from below uniformly. The power is tied to this evaluation point and weight.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for an auxiliary complex tilt. Test relative imaginary-part bounds on a gauge-invariant moment compression before inverting it. A diverging sector constant or failure of a common positive comparison measure rules out the estimate. No transfer from this polynomial norm to the full trace is known here.
