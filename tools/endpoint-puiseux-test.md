---
name: Excluding product identities at a non-Puiseux endpoint
does: Recover a finite multiset of exposures and capacities from a survival germ without assuming a particular kernel expansion.
use_when: The fastest dilation meets a singular endpoint while slower inverse functions may also have interior critical points.
kind: rigidity
field: Analytic inverse problems
status: proved
checked: Common odd ramification, pole separation and linear failure case by Codex
source: https://github.com/wwLoverZP/math-drafts-ai-assisted/blob/29f9e10e53fa6648b5ef15b8de694bb1c08bccd2/02_MS02/MS02.pdf pp. 3–5, Lemma 1, Theorem 2 and Corollary 3
found: 2026-12-26
---

## Statement

PROVED. Let $I:[0,1]\to[0,Y]$ be a continuous strictly increasing bijection, real analytic in the interior, $0<Y<\infty$. Let $X=I^{-1}$ up to $Y$ and 1 thereafter. Assume $J(x)=Y-I(1-x)$ is not $\phi(x^{1/n})$ near $0^+$ for any positive integer $n$ and analytic germ $\phi$. Then $-\log(1-eX(az))$, indexed by distinct $a>0,\ 0<e\le1$, are linearly independent as right germs at zero. Thus a positive amplitude times a finite product of the factors determines the amplitude and active pairs, counting repeats.

## Why it works

At an interior point each first nonzero term of $I-I(x_0)$ has odd order by monotonicity. A common odd multiple of the orders makes all inverses analytic in the same root parameter. Propagate a putative relation to $Y/A$ for the largest exposure $A$. Set $x=1-X(Az)$. The $e=1$ term diverges alone. The remaining terms at $A$ give $R(x)=-\sum\lambda_e\log(1-e+ex)=B(J(x)^{1/M})$ with $B$ analytic from the slower terms. CHECKED. If both sides are nonconstant, factor their increments into powers times analytic units and locally invert the root of the unit times its variable. This makes $J$ Puiseux. Otherwise the distinct simple poles of $R'$ force all coefficients to vanish.

## Limits

Zero exposures are invisible. With $I(x)=x$ the pairs $(1,1)$ and $(2,1/2)$ agree initially. For the Li kernel $I'(x)=x^{-\delta}\exp(\delta x\log(x/(1-x)))$, $0<\delta<1$, symmetry gives $J=I$ and the first correction contains $x^{2-\delta}\log x$, excluding Puiseux. This argument gives no noise bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Positive-time transfer traces do not have finite channel saturation times.
