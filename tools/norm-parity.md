---
name: A norm obstruction to odd-degree parametrizations
does: Rule out every odd-degree rational output by tracking an inert divisor through a norm tower.
use_when: One quadratic value is fixed and the hope is to make a second value linear by allowing denominators.
kind: rigidity
field: Algebraic number theory
status: proved
checked: CHECKED both square classes of the product and the two towers by hand.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/gaussian-trace/paper.pdf Proposition 7, p. 71
found: 2026-12-28
---

## Statement

PROVED. For a characteristic-zero field $K$, $Q(x,a,c)=x^2+ac$, $T=(z,u,v)\in K^3$ and $D=Q(T),r\in K^\times$ both nonsquares, let $W\in K(t)^3$ satisfy $Q(W)=r$. If $p=Q(T-W)$ is nonconstant, its rational map degree is even.

## Why it works

CHECKED. Set $X=(D+r-p)/2$, $W=(x,a,c)$. Then $u\ne0$ and
$X^2-Dr=(X-Da/u)^2-D(x-za/u)^2$.
Over $K(X)$ the left side is no norm from adjoining $\sqrt D$. If $Dr$ is square either simple root supplies an inert valuation. Otherwise $X^2-Dr$ remains irreducible over $K(\sqrt D)$ since a square root there forces $Dr$ or $r$ square in $K$. The valuation of a norm is even. Take norms down through both intermediate fields in $K(t,\sqrt D)/K(X)$. The $[K(t):K(X)]$th power is a norm, forcing this degree even. In lowest terms $X=A/B$, $A(Y)-XB(Y)$ is irreducible by linearity and coprimality, giving the stated degree.

## Limits

CHECKED. The obstruction is to parametrization degree, not to individual values. If D is square, take T = (1,0,0) and W = (t,1,r−t²) for linear output.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen for an integral over a compact group.
