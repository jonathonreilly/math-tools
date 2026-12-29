---
name: Dyadic rational tests for sorted spectral distance
does: Control the sum of eigenvalue errors by testing a trace at several resolutions near zero.
use_when: Uniform polynomial approximation would multiply the error by the matrix dimension.
kind: comparison
field: Operator theory
status: proved
checked: CHECKED the scale change, Jackson loss and extension to summable spectra (assistant)
source: https://hexagonmath.org/pdf/2612.07477v1 §4.1 and Lemma 4.3, (4.8)–(4.9), pp. 21–23
found: 2026-12-26
---

## Statement

PROVED for finite matrices. Let $n\ge2,\ a=2^n$, and $b=1,2,\ldots,a$ run over powers of two. Put $y_b(t)=b^2t/(1+(b^2-1)t)$ on $[0,1]$. Test all $Q(t)=t\sum_b p_b(y_b(t))$ with real polynomials of degree $\le32a-2$, $\|p_b\|_\infty\le2$ on $[0,1]$ and $|\sum_b p_b(y_b(t))|\le2$ there. Let $x,x'$ be decreasing lists of $N$ nonnegative numbers of sum at most one each. If $|\sum_i(Q(x_i)-Q(x'_i))|\le\eta$ for every test, then
$$\sum_i|x_i-x'_i|\le\eta+2(n+1)/a+2N/a^2.$$
CHECKED extension to summable lists. Replace $2N/a^2$ by $\sum_{t\in x\sqcup x'} t(1-y_a(t))$, counting multiplicities.

## Why it works

PROVED. For 1-Lipschitz $f$ with $f(0)=0$, telescope $f(t)y_a(t)/t$ using $\chi_1=t$ and $\chi_b=y_b-y_{b/2}$. In $y=y_b$ coordinates the latter is $3y(1-y)/(4-3y)$. Its derivative costs at most three and the factor $y(1-y)$ cancels the possible endpoint singularity of $f(t)/t$. The product is 9-Lipschitz. The normalized fourth power of the Dirichlet sum of length $16a$ applied to the pullback under $y=\sin^2(\theta/2)$ gives polynomial error at most $9\pi\sqrt3/(64a)<1/a$ per scale, with sup norm at most one. The sum stays bounded by $1+(n+1)/a\le2$.

CHECKED. Residual error per level is at most $(n+1)t/a+t(1-y_a(t))$, the latter term at most $a^{-2}$. Integrate the sign of the difference of the two counting functions to obtain a Lipschitz witness for the sorted distance. For infinite lists Tonelli applies to the individual counts since their integrals are finite.

## Limits

For a family the infinite-list remainder need not be uniformly small. Taking many levels much smaller than $a^{-2}$ at fixed total trace loses almost the full trace. The hypothesis tests a whole norm ball, with potentially expensive precision. I did not verify the arithmetic construction.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open. Compare normalized spectra on a Wilson rectangle and a proposed approximation. Test the small-eigenvalue remainder before fitting any large eigenvalues. Failure of uniform integrability kills this form of the estimate. Finite-stage success alone gives no cutoff-uniform bound.
