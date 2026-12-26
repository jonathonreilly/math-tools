---
name: Turning-point inversion of a scattering series
does: Recover local isotropic momentum coefficients successively from inverse-angular-momentum coefficients of the scattering angle.
use_when: A moving square-root turning point blocks termwise expansion of a radial action.
kind: algebraic
field: Classical mechanics and perturbation theory
status: proved
checked: CHECKED by scan author by deriving the logarithmic inversion and expanding through order three.
source: https://arxiv.org/pdf/2612.40501v1 Appendix A (A1)–(A5), pp. 12–13 and §III p. 6
found: 2026-12-26
---

## Statement

PROVED as a series identity. Fix energy $E$. Let $u$ be inverse radius and $j>0$ angular momentum in reduced units. In local isotropic coordinates suppose $p_r^2=z(E,u)-j^2u^2$ with $z=\rho^2+\sum_{m\ge1} Z_m u^m$ real analytic near zero, $\rho>0$, independent of $j$. Suppose $(\pi+\chi)/2=j\int_0^{u_*}(z-j^2u^2)^{-1/2}du$ with $u_*$ the first positive root for large $j$. Then, writing $I_m=\int_0^{\pi/2}\sin^m\theta\,d\theta$,
\[
 [j^{-m}](\chi/2)=I_m[u^m]z^{m/2}
 ={m I_m\rho^{m-2}\over2}Z_m
 +I_m[u^m]\Big(\rho^2+\sum_{k<m} Z_k u^k\Big)^{m/2}
\]
for $m\ge1$. Each leading coefficient is nonzero.

## Why it works

CHECKED. Put $w=u/\sqrt z$, invert near zero, then set $jw=\sin\theta$. This fixes the upper endpoint and gives integrand $d\log u/d\log w$ before subtracting the free value 1. Lagrange inversion on $\log(u/w)=\tfrac12\log z(u)$ gives the coefficient $[u^{m-1}]z' z^{m/2-1}/2=[u^m]z^{m/2}$. At order three this yields $\rho Z_3+Z_1Z_2/(2\rho)-Z_1^3/(24\rho^3)$.

## Limits

Requires a specified local part and asymptotic convention. Hereditary and dissipative terms do not enter this inversion. At threshold $\rho=0$ the coordinate change fails. No audit of the dimensionally regulated diagram coefficients, external tail contributions or supplement.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use seen. There is no identified single radial shell giving the two-volume Wilson free energy.
