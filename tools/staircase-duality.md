---
name: Reflecting standard monomials across a complementary grid
does: Read the initial ideal on one part of a product grid from standard monomials on the other.
use_when: An interpolation set has a much smaller complement inside a known grid.
kind: algebraic
field: Commutative algebra
status: proved
checked: Codex checked the weighted pairing and dimension argument over any characteristic.
source: https://arxiv.org/pdf/2612.36666v1 §7 pp. 17–19, Lemmas 7.1–7.4 and Theorem 7.5
found: 2026-12-28
---

## Statement

PROVED. For a finite nonempty grid \(A=\prod_{i=1}^n A_i\) in a field \(K\), let \(P\subset A,\ \delta_i=|A_i|-1\). Write \(I(B)\) for polynomials vanishing on \(B\). For every monomial order and every \(0\le\gamma\le\delta\) coordinatewise,
\[
 x^\gamma\in\mathrm{in}\,I(P)\ \Longleftrightarrow\
 x^{\delta-\gamma}\notin\mathrm{in}\,I(A\setminus P).
\]
Thus invariance of the staircase of standard monomials under all orders passes in both directions.

## Why it works

CHECKED weight evaluation at \(a\) by \(w(a)=\prod_i\prod_{b\in A_i\setminus\{a_i\}}(a_i-b)^{-1}\). Univariate leading-coefficient interpolation implies that the weighted sum of \(x^\delta\) is one and any monomial of lower degree in even one coordinate has sum zero. If both reflected monomials were initial, choose monic elements with those leading terms, multiplying by monomials if necessary. Their product vanishes throughout the grid but has leading term \(x^\delta\). Any lower term must be deficient in some coordinate since multiples outrank divisors. Contradiction. Standard monomials lie in the box by the univariate grid equations and number exactly the points by evaluation, proving equality.

## Limits

Use the same order on both sides. Distinct coordinate values make the weights invertible. General sparse point clouds without an enclosing product may incur a huge box.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. A finite interpolation basis carries no bound on the norm of extrapolation as the cutoff changes.
