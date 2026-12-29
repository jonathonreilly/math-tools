---
name: Uniform growth of marked signed partitions
does: Forces a gain from an extra marked part uniformly over an arbitrary part cutoff.
use_when: Signed Euler factors cancel to a positive product and lower-degree errors must be absorbed.
kind: bound
field: Symmetric group characters
status: proved
checked: CHECKED by Codex by prefix domination and binomial Cauchy–Schwarz. No verification of the finite strip computations.
source: https://doi.org/10.5281/zenodo.25653255 §§2 and 5, pp. 3, 7–8, Lemma 5.1 and Corollary 5.2
found: 2026-12-26
---

## Statement

PROVED. Put \(w=x/(1-x)\), \(C_k=\prod_{d=1}^k(1-(-1)^{d-1}x^d)^{-1}\), \(k\ge1\). Let \(B=C_k\), or remove its first surviving even denominator by multiplying by \(1-x^{k+1}\) for odd \(k\), \(1-x^{k+2}\) for even \(k\). Write \(a_j=[x^m]w^jB\). For \(1\le j\le m\),
\[
(m-j)a_j\le (j+1)a_{j+1}+a_{j+2},\quad
j a_{j+1}^2\le a_j((j+1)a_{j+2}+a_{j+1}).
\]
Thus \(R_i=a_{i+1}/a_i\) obeys
\(i(R_i+1)(R_i+i)/(i-1)\ge m-i+1\) for \(2\le i\le m\).

## Why it works

CHECKED. Factor \(C_k\) as the product of \(1+x^d\) for odd \(d\le k\) divided by the product of \(1-x^e\) for even \(k<e\le2k\). Thus \(g=w^j B\) has nonnegative nondecreasing coefficients. In \(xg'\) the even terms of the original logarithmic derivative contribute nonpositively after multiplication by \(g\), by pairing their alternating shifts. The removed factor also contributes nonpositively. Bound the remaining odd divisor weights by their prefix sums
\[
\sum_{q\le J}\sum_{d\mid q,\ d\ {\rm odd}}d
\le J\lceil J/2\rceil\le J(J+1)/2.
\]
Against \(g_{m-q}\), summation by parts now permits replacing the divisor weights by \(q\), giving \(a_{j+2}+a_{j+1}\). The derivative of \(w^j\) adds \(j(a_j+a_{j+1})\).

Expand \(a_j=\sum_{h<m} B_h\binom{m-h-1}{j-1}\). For \(N\ge j\), \(j\binom Nj^2/\binom N{j-1}=(j+1)\binom N{j+1}+\binom Nj\). Weighted Cauchy–Schwarz gives the second inequality. Combine at \(j=i-1\).

## Limits

The ratio bound excludes \(i=1\). Arbitrary signed truncations can destroy monotonicity. The paper uses further prefix comparisons and separate small cases for Sundaram's conjecture.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. For an expansion graded by area, check whether a bulk subtraction leaves nondecreasing coefficients after one marking and a logarithmic derivative with these prefix bounds. A single negative coefficient after smoothing defeats this proof. No such product identified.
- Sundaram's conjecture (2026-12-26), CITED, worked for the paper's long columns. To extend across wider strips, compare the gain at the marking degree with the total next-order character error in §6. A loss there ends that absorption argument.
