---
name: Chebyshev localization of a spherical SOS certificate
does: Pay degree to reduce the error of removing a quartic perturbation that vanishes at a pole.
use_when: Multiplication by the squared transverse radius makes the difficult form a sum of squares.
kind: comparison
field: Polynomial optimization
status: proved
checked: CHECKED the three SOS factors, degree budget and the endpoint normalization by hand.
source: https://arxiv.org/pdf/2612.39852v1 §3.2 Lemma 3.5, (16)–(18), pp. 11–12
found: 2026-12-26
---

## Statement

PROVED for the lifted Choi–Lam form, with the following general version by the same calculation. On the unit sphere in variables $(x,t)$ put $q=\|x\|^2=1-t^2$. Let $f$ be a nonnegative quartic vanishing at a pole, with $qf$ a sum of squares of degree at most six modulo the sphere equation. Define $e_k(f)$ as the minimum on the sphere minus the supremum of $a$ for which $f-a$ agrees there with a sum of squares of polynomials of degree at most $k$. For $k,m\ge2$ integers and $\delta\ge0$,
$$ e_k(f+\delta q^2)\ \ge\ e_{k+2m}(f)-\delta/m^4.$$
Both minima are zero. Thus a lower bound $e_j(f)\ge c j^{-4}$ for large $j$ persists with constant $c/162$ for $0\le\delta\le c/162$ by taking $m=k$.

## Why it works

For $t=\cos\theta$ set $U=\sin(m\theta)/\sin\theta$ (polynomial continuation), $T=\cos(m\theta)$ and $\Lambda=(U/m)^4$. A certificate for $f+\delta q^2-a$ has $a\le0$. Use
$$f-a+\delta/m^4=\Lambda(f+\delta q^2-a)+(1-\Lambda)(f-a)+\delta(1-q^2U^4)/m^4.$$
CHECKED. The quotient $\sigma=(m^2-U^2)/(1-t^2)$ is polynomial and nonnegative on the real line, since $|U|\le m$ inside and $|U|\ge m$ outside by the hyperbolic formula. CITED univariate nonnegativity implies SOS. The middle term becomes $\sigma(m^2+U^2)(qf-aq)/m^4$. The last uses $1-q^2U^4=T^2(1+qU^2)$. The degrees are at most $2k+4m-4,4m,4m$, respectively. Take the supremum.

## Limits

CITED the paper's baseline lower bound (Theorem 3.4), not replayed. For $f=x_3^4+\sum_{0\le i<j\le2}x_i^2x_j^2-4x_0x_1x_2x_3$ a fifth, unused variable is essential to that lower bound. The estimate is one-sided. It does not accelerate every hierarchy.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED a useful transfer. On SU(2) with scalar coordinate $t$, $U$ is the character of dimension $m$ and $\int\Lambda\,dg=m^{-3}$. This controls small transverse radii under bounded densities. See [line-holonomy](line-holonomy.md) for the spin sum and its obstruction. ARGUED. A direct gap deduction fails if an invariant transfer mode survives all the filters.
