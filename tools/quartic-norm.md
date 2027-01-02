---
name: Two progressions for even quartic norm shifts
does: Reduces all rational two-square translates of an even quartic to two square progressions.
use_when: An unbounded family of rational parametrizations obscures a low-degree coefficient obstruction.
kind: rigidity
field: Number theory
status: proved
checked: Codex checked conjugate factor pairing and both coefficient cases.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-conic.pdf pp. 3–4, Proposition 3
found: 2026-12-26
---

## Statement

**PROVED** For \(P=bT^4+cT^2+e\in\mathbb Q[T]\), \(b\ne0\), if \(P+a\) is a sum of two squares in \(\mathbb Q(T)\) then \(b\) is a positive rational norm from \(\mathbb Q(i)\) and at least one of
\[
 (e+a)/b,\qquad (e+a)/b-(c/(2b))^2
\]
is a rational square. Uniformly in the coefficients at most \(N^{3/5+o(1)}\) integers \(1\le a\le N\) work. The conclusion persists after an invertible rational affine substitution and finite odd-degree extension.

## Why it works

**CHECKED** In a rational norm, conjugate monic irreducibles have equal orders and fixed ones have even order. As the result is polynomial, taking one of each pair and half of each fixed exponent gives a polynomial norm. Normalize its quadratic factor to be monic. Zero cubic coefficient forces imaginary linear coefficient, so the norm divided by \(b\) is \((T^2+u)^2+(vT+w)^2\). Now \(vw=0\) by the missing linear term. If \(w=0\) the constant is square, and if \(v=0\) then \(2u=c/b\). Use the odd-degree argument of [pell-norm-test](pell-norm-test.md).

## Limits

These are necessary tests. The uniform count uses the CITED Bombieri–Zannier progression bound after clearing denominators by a square. I did not check that external theorem.

## Tried on

- Erdős 675(i) (2026-12-26) — PROVED obstruction to a fixed even quartic parametrization, allowing arbitrary rational functions.
- Yang–Mills (2026-12-26) — ARGUED no use. There is no scalar quartic identity underlying the proposed estimate.
