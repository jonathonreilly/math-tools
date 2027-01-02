---
name: Observable posterior growth from one ball
does: Control the projected mean after Gaussian observation uniformly over priors with fixed mass in one ball.
use_when: A marginal density in a Bayesian ratio is tiny in the tails and the observation has a nullspace.
kind: bound
field: Bayesian estimation
status: proved
checked: Gaussian exponent difference and nullspace counterexample by Codex (hand check)
source: https://hexagonmath.org/2612.09525v1 §5.2, linear growth from mass in a ball
found: 2026-12-29
---

## Statement

PROVED. Observe $y=Ah+N$ for real finite-dimensional $A$, independent $N\sim N(0,S)$ with $0<\alpha I\le S^{-1}\le\beta I$. A probability density $g$ gives the closed radius-$R$ ball about zero mass at least $1/4$, $R>0$. Let $P$ project orthogonally onto $(\ker A)^\perp$ and $\sigma$ be the smallest nonzero singular value. For every $y$ where the posterior mean exists,
$$\|P E_g[h\mid y]\|\le \frac{4\sqrt{\beta/\alpha}}{\sigma}(\|y\|+\|A\|R)+\frac4{\sqrt\alpha\,\sigma}.$$
If $A=0$ the projected answer is zero.

## Why it works

CHECKED. Write $t=\|Ph\|$ and let $M$ be the first term. Divide the likelihood by the evidence lower bound from the ball. Above $M$, the residual is at least $3\sigma t/4$, while the worst exponent cost inside the ball uses $\beta(\|y\|+\|A\|R)^2\le\alpha\sigma^2t^2/16$. The likelihood ratio is at most $4e^{-\alpha\sigma^2t^2/4}$. Multiplying by $t$ costs at most the displayed additive term using $e^{z^2}\ge2z$. Integrate against the prior there and charge $M$ against posterior mass elsewhere.

## Limits

CHECKED. With $A=(1,0)$ take independent bounded coordinates and move three quarters of the second marginal arbitrarily far while keeping the remaining quarter near zero. The observed law stays fixed and the full mean diverges along the sequence. No uniform estimate on that component follows. The paper's mixture approximation and convergence theorems were not audited.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. A Gaussian block observation could bound its visible response. Test the smallest retained singular value and ball mass under refinement first. Vanishing mass or an uncontrolled null sector defeats this use. No control of the trace defect follows.
