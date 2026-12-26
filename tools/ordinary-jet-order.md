---
name: Saturated derivative rows at an ordinary point
does: Bound the vanishing order of a moving matrix coefficient by poles of finitely many derivative rows.
use_when: The differential system is regular in a local parameter but differentiation in a ramified base coordinate creates poles.
kind: bound
field: Differential algebra
status: proved
checked: CHECKED by Codex via saturation, a divisibility argument in the quotient and determinant orders. Global degree bounds for the slicing operation not checked.
source: Ordinary-point zero estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quaternionic-Division-Points-on-Curves-in-the-Siegel-Threefold-September-24-2026/build/sections/02-interpolation.tex#L228-L399 | Ordinary differential multiplicity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/09-interpolation-proof.tex#L128-L343
found: 2026-12-26
---

## Statement

PROVED within the multiplicity estimate. Let \(X\) be a smooth complex projective algebraic curve, \(x\) a point with parameter \(t\), and \(a\) a rational function of order \(e\ge1\) there. Let \(\delta=d/da\), and let \(y\) be a holomorphic horizontal column solving \(\delta y=B y\) for a rational matrix, with \(B\,da\) holomorphic at \(x\) in the chosen frame. For a rational row \(r\) put \(f=ry\ne0\) as a germ. Define
\[
 r_0=r,\quad r_{j+1}=\delta r_j+r_jB .
\]
Let \(s\) be the first dependent row index over the function field. If a common effective pole divisor for all entries of rows \(0,\ldots,s-1\) has degree \(P\), then
\[
 \operatorname{ord}_x f\le(s-1)e+(2s-1)P .
\]

## Why it works

The first relation is stable under further differentiation in the sense that the span of the first \(s\) rows is stable under the row connection. Its kernel is preserved by the column connection. Intersect this kernel with the lattice of regular germs. The saturated module is a direct summand over the local discrete valuation ring. Differentiation in \(t\) preserves it since the connection is regular there. A nonzero horizontal section of the quotient has nonzero initial value by uniqueness. Thus \(y\) is primitive modulo the kernel.

The matrix of these rows has Smith exponents each at least \(-P\). A nonzero maximal minor has polar degree at most \(sP\), hence vanishing order at most \(sP\). The sum of exponents is at most that order. The largest exponent is therefore at most \((2s-1)P\). In Smith coordinates some nonkernel component of \(y\) is a unit, so some \(\delta^j f\) has order at most this bound. Each differentiation costs at most \(e\) in order because \(da/dt\) has order \(e-1\).

## Limits

At a regular singular point \(y'=Ny/t\), \(r=1\), one would get \(s=1,P=0\) despite \(y=t^N\). Regularity in the local coordinate is essential. For several divisors choose a combination preserving the least order on each by avoiding one proper hyperplane per divisor. With \(D\) divisors the integer grid \(0,\ldots,D\) in each coefficient suffices. A uniform polynomial conclusion also needs fixed rank and a polynomial pole budget.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Test whether a fixed-rank regular connection can govern the physical scaling family. A singular running coupling or rank growing with volume defeats this bound.
- Zero estimates for periods and effective André–Oort (2026-12-26, ARGUED, untested). Slice transversely and compare the pole divisor with the degree of the slice. Verify that the slice preserves the leading term.
