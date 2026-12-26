---
name: Determinant order from a transverse monomial count
does: Converts joint vanishing and a positive rank fraction into a common divisorial factor of all maximal minors.
use_when: Vanishing can hide in transverse variables but there are too few high transverse degrees to carry the rank.
kind: bound
field: Complex geometry
status: proved
checked: Reader derived the finite row bound and its asymptotic constant. The construction of the current and the positive rank fraction was not checked.
source: §5, incidence order to determinant vanishing https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-semiampleness-of-nef-adjoint-classes-on-compact-Kahler-manifolds-October-6-2026/numerical-generalized-abundance.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Numerical-semiampleness-of-nef-adjoint-classes-on-compact-Kahler-manifolds-October-6-2026/build/sections/05-zero.tex#L1290-L1543)
found: 2026-12-26
---

## Statement

PROVED · In the following local form let \(R\) be a discrete valuation ring with uniformizer \(u\). Use the degree \(m\) monomials in \(n\ge1\) internal variables \(H\) and \(n+1\) transverse variables \(Y\) as rows of a rank \(r\) matrix of \(r\) columns over \(R\). Each column polynomial belongs to \((u,Y)^b\), \(b\ge0\) integral, at the generic point of that center in the chart \(H_1=1\). Put \(0<\delta<1\) and
\[
B=\sum_{\ell>(1-\delta)m}^{m}{\ell+n\choose n}{m-\ell+n-1\choose n-1}.
\]
CHECKED · Every maximal minor has valuation at least
\[
(r-B)_+\,[b-(1-\delta)m]_+ .
\]
In particular if \(B<r/2\) and \(b\ge(1-\delta/2)m\), the common order is at least \(\delta mr/4\).

## Why it works

CHECKED · In the associated graded ring the transverse monomials are independent over the residue function field in the internal ratios. A coefficient of transverse degree \(\ell\) is divisible by \(u^{(b-\ell)_+}\). At most \(B\) selected rows can escape the indicated cost. Factoring the remaining rows proves the bound even with cancellations. Counting internal degree below \(\delta m\) gives
\[
B\le {m+n\choose n}{\lceil\delta m\rceil+n\choose n},\quad
\limsup B/{m+2n\choose 2n}\le {2n\choose n}\delta^n.
\]
Choose \(\delta\) using the rank fraction before sending \(m\) to infinity.

PROVED · In the application one divides the determinant map by that power of the exceptional equation. This **adds** the exceptional divisor to the source line. Adding the resulting upper class bound to a positivity lower bound cancels the unknown determinant class.

## Limits

CHECKED · Vanishing at a single special internal direction allows cancellation between internal monomials. A rank concentrated among the \(B\) exceptional rows gives no guaranteed gain.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. For a polynomial block response near commuting holonomies, use normal directions to the commuting locus as \(Y\). First test whether the relevant rank fraction survives the representation cutoff and whether every column has joint order proportional to degree. A constant channel or sparse exceptional rows carrying all the rank kills the bound. Even a large determinant order allows a singular value near one.
