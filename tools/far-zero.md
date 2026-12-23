---
name: Far zero from competing monopole and dipole terms
does: Locate or exclude a distant equilibrium without a uniform relative error near the zero.
use_when: Leading terms of different radial orders cancel and a derivative remainder is available.
kind: local-to-global
field: Potential theory
status: proved
checked: CHECKED radial and angular bounds, derivative eigenvalues and contraction scaling
source: https://hexagonmath.org/2612.05834v1 §4 Prop. 4.1 pp. 8–9, remainder estimate p. 10
found: 2026-12-22
---

## Statement

PROVED. For finitely many point charges $q_i$ at $|a_i|\le1$ in $\mathbb R^3$, let $q=\sum q_i\ne0$, $p=\sum q_i a_i\ne0$. For $R=|x|\ge2$, $u=x/R$, write the field as
$$E(x)=\sum_i q_i(x-a_i)/|x-a_i|^3=(qx+3(p\cdot u)u-p)/R^3+G(x).$$
Take $|G|\le K/R^4,\ \|DG\|\le K/R^5$. Put $\lambda=K/|p|$, $x_*=-2p/q$, $R_*=|x_*|$, $\rho=C_0\max(1,\lambda)$ for a sufficiently large absolute constant. All zeros with $R\ge\rho$ lie within $4\lambda$ of $x_*$. There is exactly one, nondegenerate of index $\operatorname{sgn}q$, if $R_*\ge2\rho$, and none if $R_*\le\rho/2$.

## Why it works

At a zero the transverse equation bounds the sine of the angular error by $\lambda/R$. The radial equation fixes the hemisphere and gives $|R-R_*|\le\lambda R_*/R\le2\lambda$. The derivative of the principal numerator at $x_*$ has eigenvalues $q,-q/2,-q/2$. On the proposed ball its variation is $O(|p|\lambda/R_*^2)$ and the differentiated remainder costs $O(K/R_*^2)$. Relative to $|q|$ both shrink as $\lambda/R_*$. Freeze the inverse derivative there. The displacement at the centre is at most $\lambda$ and the Lipschitz factor can be made at most $1/4$.

## Limits

The transition window is undecided. A vanishing dipole may allow two far zeros. I did not verify the random-site asymptotic. The bound uses the actual remainder and can lose cancellation if one sums absolute charges first.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct application seen. This is an isolated root estimate and supplies no many-state bound. It helps separate the distant part of Maxwell’s equilibrium problem.
