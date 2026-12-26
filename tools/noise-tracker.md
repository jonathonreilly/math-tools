---
name: Noise-variance tracking with a corrected fast variable
does: Make a polynomial drift respond to the variance of additive noise while cancelling the fastest rate from the error equation.
use_when: The noise parameter is absent from the drift but a slow variable should track it.
kind: construction
field: Stochastic dynamical systems
status: proved
checked: CHECKED the generator cancellation and the cutoff penalty constant by hand.
source: https://hexagonmath.org/2612.08237v1 §§2 and 4, filter lemma and deviations part (b)
found: 2026-12-26
---

## Statement

PROVED. Let $\mathcal L=b\cdot\nabla+(s/2)\Delta$ for constant $s\ge0$ on coordinates including $Z,u$ and others $X$. Take positive rates $\Gamma,K$, with $K$ a $C^2$ function of $X$ alone, and drift components $b_Z=-\Gamma Z,\ b_u=K(2\Gamma Z^2-u)$. For $w=u+KZ^2-s$,
$$\mathcal Lw=-Kw+Z^2(K^2+\mathcal LK).$$
For any $C^2$ vector error $v$ satisfying $v\cdot\mathcal Lv\le-A|v|^2+E|v|$, $s\|\nabla v\|_F^2\le E$, $A>0,E\ge0$, set $G(t)=(t-1/4)_+^3/(1+(t-1/4)_+)^2$. Then
$$\mathcal LG(|v|^2)\le -A |v|^2 G'(|v|^2)+42E^2/A.$$

## Why it works

CHECKED. Apply $\mathcal L$ to $Z^2$ to obtain $s-2\Gamma Z^2$. There is no mixed derivative with $K$, so the largest terms cancel. For $t=|v|^2$ the chain rule bounds the error by $E(2\sqrt t\,G'+G'+2tG'')$. With $h=(t-1/4)_+$, $G'=h^2(h+3)/(1+h)^3$, $G''=6h/(1+h)^4$. The three squared summands are bounded by $4,4,48$ times $tG'$ respectively. Cauchy and completion of the square give 42. Apply to $w/\delta$ and pay residual powers of $Z$ with an extra Lyapunov term.

## Limits

The identity alone gives no concentration. It needs independent coordinate diffusion or explicit covariance corrections, bounds on $\mathcal LK$ and control of $Z$. The source formalization lists six outside hypotheses, including stochastic criteria and the Diophantine representation theorem. I did not replay it.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A dissipative estimate for auxiliary stochastic time need not control the physical transfer operator.
