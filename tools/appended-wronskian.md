---
name: A sign test for an appended Wronskian
does: Certify a pole-free logarithmic derivative of a ratio of two Wronskians using the support of maximal minors.
use_when: A totally positive ordered family acquires one extra column at an interior spectral parameter.
kind: algebraic
field: Integrable systems
status: proved
checked: CHECKED by scan author by multilinearity, column order and an equivalent two-rank test.
source: https://arxiv.org/pdf/2612.40439v1 Lemmas 2.6–2.7 and Proposition 3.3, Theorem 3.4, pp. 7–12
found: 2026-12-26
---

## Statement

PROVED in the elliptic setting, stated at the determinant step. Take $1\le N\le M$, parameters $a_1<\cdots<a_M$ and $a_*$ possibly coinciding with one of them. Suppose real smooth functions $\psi_a$ have strictly positive Wronskians (successive derivative rows) for every strictly increasing choice of $N$ or $N+1$ distinct parameters from this family on the domain. Let $A$ be real $N\times M$ of rank $N$ with all maximal minors nonnegative, $f_i=\sum_j A_{ij}\psi_{a_j}$. Among nonzero basis minors omit those using $a_*$. If any remain and all remaining bases use exactly $r$ parameters above $a_*$, then
\[
 W(f_1,\ldots,f_N)>0,\qquad (-1)^r W(f_1,\ldots,f_N,\psi_{a_*})>0.
\]
Their ratio has a smooth log absolute derivative.

## Why it works

PROVED. Cauchy–Binet expands each determinant. Repetition kills a term, and moving the appended column past the larger parameters contributes exactly $r$ swaps. For Lamé waves the ordered Wronskian input uses a CITED elliptic product identity. The paper gives a recursion by differentiating ratios to the first wave and shifting all other arguments by its parameter. The pair factors have the sign of the parameter difference.

CHECKED. Delete the equal column and let $L,R$ be the submatrices below and above the threshold. The test is equivalent to $\operatorname{rank}[L\ R]=N$ and $\operatorname{rank}L+\operatorname{rank}R=N$. Indeed bases contain at most $\operatorname{rank}R$ right columns and at least $N-\operatorname{rank}L$, and either extreme is attained by extending a basis of one side.

## Limits

Total nonnegativity alone does not control the second sign. With $N=1$, $\psi_a=e^{ax}$, $a=\pm1$, $a_*=0$, equal coefficients give an appended determinant vanishing at zero. No independent check of the full PDE calculation.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct application. A signed representation sum would first need ordered determinants and a common split rank. Positive single-plaquette coefficients do not provide them.
