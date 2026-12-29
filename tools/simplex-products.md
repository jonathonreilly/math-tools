---
name: Product obstruction to simplex maximization
does: Test an affine volume benchmark by proving an exact product law and comparing consecutive benchmark ratios.
use_when: An alleged extremizer is specified in each dimension and independent coordinate blocks are allowed.
kind: counterexample
field: Convex geometry
status: proved
checked: CHECKED by Codex, facet normalization and derived first dimension and all-dimension gain, with boundary arithmetic checked in Lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-product-counterexample-to-the-simplex-maximum-for-projection-body-volume-September-24-2026/paper.pdf §§2–4, product identity, simplex calculation and excess
found: 2026-12-26
---

## Statement

**PROVED** For a full-dimensional convex polytope \(P\) in dimension \(d\ge2\) let the support function of \(\Pi P\) on unit \(u\) be the \((d-1)\)-volume of its orthogonal projection onto \(u^\perp\). Write \(R_d(P)=|\Pi P|/|P|^{d-1}\). For orthogonal Cartesian factors \(A,B\) of dimensions \(r,s\ge2\),
\[
 \Pi(A\times B)=(|B|\Pi A)\times(|A|\Pi B),\qquad
 R_{r+s}(A\times B)=R_r(A)R_s(B).
\]
Every \(d\)-simplex has value \(c_d=(d+1)d^d/d!\). Two 10-simplices give a ratio over the 20-simplex of
\[
 \rho=\frac{121\binom{20}{10}}{21\cdot2^{20}}=1+\frac{335380}{22020096}>1 .
\]
The paper also gets exponential excess in all sufficiently high dimensions.

**CHECKED by hand · Extension here.** Within products of simplices with each dimension at least two, 20 is the first violating dimension. For **every** \(n\ge20\), write \(n=10k+d,\ 10\le d\le19\). The product of \(k\) ten-dimensional simplices and one \(d\)-simplex beats \(c_n\) by a factor at least \(\rho^k\ge\rho^{n/29}\).

## Why it works

**PROVED** For each facet take area times outward unit normal. Halve the sum of absolute dot products with the viewing direction because almost every projected line meets two facet interiors. Thus each vector generates a centered segment of that full length in the projection body. A product facet has one full factor, which multiplies area by its volume, giving the product law. For the standard simplex the vectors multiplied by \((d-1)!\) are the negative coordinate axes and the all-ones vector. Up to translation one gets a unit cube extruded along its diagonal, of volume \(1+d\) by summing the shadows of the cube facets. Divide by \(((d-1)!)^d\) and normalize by \((1/d!)^{d-1}\). Under an invertible linear map \(L\) each area vector transforms by \(|\det L|L^{-t}\), so the ratio is affine invariant.

**CHECKED** Put \(a_m=c_{m+1}/c_m=(m+2)(1+1/m)^m/(m+1)\). For real \(m\ge2\), the derivative of its log is
\[
 \log(1+1/m)-(m+3)/[(m+1)(m+2)]<0.
\]
The strict trapezoid bound on the integral of \(1/t\) from \(m\) to \(m+1\) is \((2m+1)/(2m(m+1))\), at most the subtracted term by \(m\ge2\). Thus \(c_rc_s/c_{r+s}\) increases in either argument by comparing \(a_r\) with \(a_{r+s}\). At fixed sum it is largest at the most balanced split, by comparing \(a_r\) with \(a_{s-1}\) for \(r<s\). For sums at most 19 the maximum is bounded by \(c_9c_{10}/c_{19}<1\). Merging pairs proves the result for arbitrarily many factors. Above the break, adding a 10-block to any dimension at least 10 pays at least \(\rho\) each time. Finally \(n\le29k\).

## Limits

**CHECKED** [Lean arithmetic](../work/Arithmetic.lean) and [log](../work/arithmetic.log) check the two factorial comparisons, the integer inequality for the trapezoid comparison, and the block count. The geometric and calculus arguments are by hand. The first dimension refers only to this family. **CITED** The introduction credits different counterexamples from dimension nine. This leaves the optimal upper constant undetermined. The polar functional obeys different formulas.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Worked as a stress test only. For independent tensor factors transfer purities multiply, so \(m\) factors of purity \(q<1\) cost \(m(-\log q)\). This kills attempts to use a fixed per-channel saving without a summable count. It proves no Wilson factorization.
- **ARGUED** Sharp upper projection-volume constants (2026-12-26) · For any proposed sequence \(C_d\) of best constants check \(C_{r+s}\ge C_r C_s\) before searching for a supporting inequality. One failed split refutes the sequence.
