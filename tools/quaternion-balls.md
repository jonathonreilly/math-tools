---
name: Two real balls for a positive complex orthogonality constraint
does: Parametrizes a positive Hermitian four by four matrix whose entrywise conjugate is its inverse.
use_when: Diagonal rescaling of a congruence leaves a noncompact complex orthogonality equation in dimension four.
kind: algebraic
field: Matrix analysis
status: proved
checked: Codex checked the logarithm, commuting quaternion actions and inverse change of variables by hand.
source: https://doi.org/10.5281/zenodo.25646943 §4.2, pp. 9–10.
found: 2026-12-26
---

## Statement

PROVED. For \(v,w\) in the open unit ball of \(\mathbb R^3\), let \(L(v),R(w)\) be real matrices of left and right multiplication by the corresponding imaginary quaternions on \(\mathbb H\). Exactly the positive definite Hermitian \(4\times4\) matrices \(E\) with \(E\bar E=I\) are
\[
 E=\frac{(I+iL(v))(I+iR(w))}
 {\sqrt{(1-|v|^2)(1-|w|^2)}} .
\]
The two vectors are unique. The bar denotes entrywise conjugation.

## Why it works

CHECKED. The Hermitian logarithm satisfies \(\overline{\log E}=-\log E\), so it is \(i\) times a real skew matrix. The left and right imaginary multiplication spaces have dimension three each and zero intersection since an imaginary quaternion commuting with all quaternions is zero. The two parts commute. Since \(L(a)^2=-|a|^2 I\), exponentiation gives \(\cosh|a|\,I+i\sinh|a|\,L(a/|a|)\) and likewise on the right. Use \(v=\tanh|a|\,a/|a|\), continuously zero at zero. The inverse uses \(\operatorname{arctanh}\). This also proves positivity in the converse.

## Limits

The unit sphere is excluded. A compact interval proof needs an independent conditioning bound. The paper obtains one from the probability threshold. I did not audit the resulting cover. A parameterized direction alone need not be physically realizable.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. SU(2) left and right actions occur naturally, but a general positive seam Gram matrix need not satisfy \(E\bar E=I\). A real diagonal matrix with unequal positive entries already fails in general.
- Heralded Bell-state optimization beyond eight modes (2026-12-26) — ARGUED, open. The four-signal constraint persists, while completion by the remaining herald rows changes.
