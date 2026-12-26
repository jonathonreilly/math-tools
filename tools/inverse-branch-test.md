---
name: Removing unwanted branch points of an inverse sine
does: Constrain endpoints of a two-cut characteristic by forcing its inverse-function discriminant to be a square.
use_when: A complex Burgers solution is encoded by a sine and the allowed branch points are specified separately.
kind: algebraic
field: Integrable hydrodynamics
status: conditional
checked: CHECKED by factoring the discriminant and treating half filling separately.
source: https://arxiv.org/pdf/2612.39868v1 §III F.2 (64)–(81), PDF pp. 12–14
found: 2026-12-26
---

## Statement

PROVED algebra given the ansatz. Fix $c>0$, $0<a<c<b$, $0<\rho<1$ and $s=\sin(\pi\rho)$. Take
$$F(w)=s\frac{\sqrt{(w^2-a^2)(w^2-b^2)}}{w^2-c^2},\quad F(\infty)=s.$$
Set $A=a^2,B=b^2,C=c^2$, $p=\sin^2(\pi\rho/2)$. Then $1-F^2$ is a square in the rational function field $\mathbb C(w^2)$ iff
$$ C=p A+(1-p)B\quad\text{or}\quad C=(1-p)A+p B.$$
Thus no extra square-root cut comes from $\sqrt{1-F^2}$ under either choice. Uniqueness of a physical saddle is a separate question.

## Why it works

The XX-chain characteristic solves $\zeta=F(x+i\tau\zeta)$ with $\zeta=\sin(\pi\rho(x,\tau)+i\phi)$. Inverting the sine introduces critical values $\pm1$. CHECKED. Clear the denominator to get $N(u)=(u-C)^2-s^2(u-A)(u-B)$ for $u=w^2$. The discriminant is $4s^2(C-pA-(1-p)B)(C-(1-p)A-pB)$. A quadratic over $\mathbb C$ is a square precisely when this vanishes. At half filling $N$ has degree at most one, hence is a square in $\mathbb C(u)$ precisely when its linear coefficient $A+B-2C$ vanishes.

## Limits

CHECKED. If one asks only for a square in $\mathbb C(w)$, there is one more possibility. A simple root in $u$ still gives simple roots in $w$ unless it is zero. Only at half filling can there be just one such root. When $C^2=AB$ this gives $N(w^2)=(A+B-2C)w^2$ with square root odd in $w$. The paper uses the symmetric choice $2C=A+B$. The extra algebraic possibility alone says nothing about competing saddles. Pole logarithms, sheet choice and global minimization remain separate.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use without a characteristic equation and a justified list of admissible cuts. Even an algebraic square alone need not pick the desired physical sheet.
