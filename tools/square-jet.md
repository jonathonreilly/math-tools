---
name: Detecting flat polynomial relations with negative square tests
does: Reduce equality at a positive point to finitely many strict sign tests on a nonmultiplicative lift.
use_when: The first error on a lifted square is minus a squared derivative at a root.
kind: logic
field: Effective asymptotics
status: proved
checked: Reader checked the product rule, Wronskian degree and simultaneous tests. No transcendence hypothesis used.
source: https://arxiv.org/pdf/2612.40058v1 §5, Theorem 5.1 and Lemmas 5.3–5.4, pp. 10–12
found: 2026-12-26
---

## Statement

PROVED, abstracted. Let \(D=\sum_{j=0}^m Z_0^j Z_j\partial_{Z_j}\), y a positive real vector. Suppose a lift L of polynomials to real analytic germs at w=0 has \(L(A^2)(0)=A(y)^2\) and, when A(y)=0, \(L(A^2)'(0)=-((DA)(y))^2\). Write N(A) if this germ is negative for all small positive w. For a nonzero polynomial H with s monomials set
\[
 K=s-1+\sum_{\nu\in\mathrm{supp}(H)}\nu_0+\max(m-1,0)\binom s2 .
\]
Then H(y)=0 iff for some 0≤j<K both \(N(D^jH)\) and \(N(H+D^jH)\) hold.

## Why it works

CHECKED. Parametrize the D-flow by z=exp(t). Its coordinates are \(y_0z,\ y_j\exp(y_0^j(z^j-1)/j)\) for j≥1. Monomials restrict up to constants to \(z^{\nu_0}e^{P_\nu(z)}\) with exponents of degree ≤m. Group identical exponents and compare growth at positive infinity to obtain independence. The analytic Wronskian is nonzero. Removing its exponential leaves degree ≤K−s+1 since row i of derivatives costs ≤i max(m−1,0). Replacing one column by the restricted H shows its vanishing order at 1 is ≤K. At a root let j+1 be the first nonzero derivative order. Both tested polynomials then vanish simply along the flow, even for j=0. Conversely negativity forces both values to vanish, hence their difference does.

In the paper \(y_j=\exp(e^j)\). Extend linearly from the monomial with exponent ν by sending it to \((1+w\sum_j\nu_j(1+jw)^{1/w})^{1/w}\). The linear error on a monomial equals its value times \(-[(\sum_j\nu_je^j)^2+\sum_j j^2\nu_j e^j]/2\). On a square at a root only the cross term of the first square survives, giving the negative derivative square.

## Limits

Testing just H can miss a multiple zero. The bound does not make the sign oracle effective. For K=0 the empty disjunction is false.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The Wilson estimate is an inequality in a regime without a finite-degree flow model.
