---
name: Global contact before local instability
does: Locate the first rate–distortion transition by minimizing an entropy cost per unit saving.
use_when: A local Hessian suggests a threshold but a displaced atom may enter earlier.
kind: comparison
field: Information theory
status: proved
checked: CHECKED by Codex by expanding the inverse tilt and testing the derivative along a two-atom mixture.
source: https://arxiv.org/pdf/2612.40972v1 — §II, Theorem 5 and Proposition 6, Appendix B
found: 2026-12-26
---

## Statement

PROVED. Let the convex hull of the support of a real random variable $X$ be a compact interval $S$, with mean $m$ and variance $V>0$. Let $\phi$ be $C^4$ near $S$ with $\phi''>0$. Use reconstructions $Y\in S$ and loss $d(x,y)=\phi(x)-\phi(y)-\phi'(y)(x-y)$. Over all channels, $Y=m$ minimizes $I(X;Y)+s\,E d(X,Y)$ in nats for $s>0$ exactly when
$$s\le s_c=\inf_{u\in S,\ u\ne m}\frac{\sup_t(tu-\log E e^{tX})}{d(u,m)}.$$
Writing $\kappa_3=E(X-m)^3$, one has $0<s_c\le1/(V\phi''(m))$. The inequality is strict and a minimizer off $m$ exists if $\kappa_3/V^2+\phi'''(m)/\phi''(m)\ne0$.

## Why it works

Minimize first over channels with an auxiliary reproduction prior $Q$ in the relative entropy, then over $Q$. The resulting convex objective is $-E\log \int e^{-sd(X,y)}dQ(y)$. CHECKED. In direction $\delta_y-\delta_m$ its derivative is $1-Ee^{s[d(X,m)-d(X,y)]}$. The exponent is affine in $X$. At fixed tilted mean $u$, the cheapest entropy is the Legendre transform above, including cost $-\log P(X=u)$ at endpoints. Maximizing over $y$ then cancels $d(u,y)$ at $y=u$.

CHECKED. Inverting the tilted mean gives $t=h/V-\kappa_3h^2/(2V^3)+O(h^3)$ at $u=m+h$. Integrate in $h$ and divide by the loss. The ratio divided by its limiting value equals $1-h(\kappa_3/V^2+\phi'''/\phi'')/3+O(h^2)$ with derivatives at $m$. Either sign of $h$ is available.

## Limits

Vanishing cubic term is inconclusive. The result locates loss of optimality, without giving the entire law above threshold. The joint scaling theorem in §IV was not independently verified.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open as a diagnostic only. For a proposed entropy bound on a bounded plaquette statistic at its local quadratic constant, test the third cumulant first. A nonzero value defeats that constant for quadratic loss. The statistic alone supplies no comparison of the two torus partition functions.
