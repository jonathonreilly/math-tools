---
name: Bounding a fitted perturbation by one directional Hessian error
does: Control displacement from the population Newton step using a one-sided objective remainder and the Hessian perturbation on that step alone.
use_when: The natural localization norm differs from the loss norm or the Hessian error is large in irrelevant directions.
kind: bound
field: Matrix perturbation theory
status: proved
checked: CHECKED here by completing the scalar quadratic and tracking the chart error
source: https://arxiv.org/pdf/2612.36419 §2, Thm 2.1, pp. 8–9 and application on p. 18
found: 2026-12-27
---

## Statement

PROVED, in tangent coordinates. Let $g(y)=c+\langle b,y\rangle+\frac12\langle y,Hy\rangle+h(y)$ on a finite-dimensional real inner-product space restricted to a ball $B$ in any localization norm. Let $H_0,H$ be symmetric positive definite, $\lambda=\lambda_{\min}(H)$, $z=-H_0^{-1}b$. Suppose $\hat y,z\in B$, $g(\hat y)\le g(z)$ and $h(z)-h(y)\le L\|y-z\|+\eta$ on $B$, $L,\eta\ge0$, in the inner-product norm. Then with $A=L+\|(H-H_0)z\|$,
$$\|\hat y-z\|\le \frac{A+\sqrt{A^2+2\lambda\eta}}{\lambda}\le 2A/\lambda+\sqrt{2\eta/\lambda}.$$
For a matrix manifold with induced metric, pull back at the population minimum $X_0$ by a second-order retraction $R$, take the two Hessians there and the perturbed gradient $b$. To bound $\|R(\hat y)-X_0-z\|$ add $\|R(\hat y)-X_0-\hat y\|$.

## Why it works

CHECKED. Expand the quadratic part about $z$, leaving the linear residual $b+Hz=(H-H_0)z$. With $d=\|\hat y-z\|$, optimality yields $\lambda d^2/2\le Ad+\eta$. The positive root gives the first bound. A residual that annihilates $z$ costs nothing even if its operator norm is large. In orthogonal synchronization the paper also uses that the derivative of polar projection at identity takes the skew part, killing symmetric spectral rescaling.

## Limits

Positive curvature at the origin does not localize either point. Quotient symmetries must first be removed. An objective error of order $\eta$ can cost order $\sqrt\eta$. I did not check the stochastic localization estimates.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. A local gauge-fixed saddle estimate is possible only after separating gauge and flat directions. Test the smallest retained Hessian eigenvalue against the directional residual as the box grows. This controls an optimizer, with no entropy estimate for the integral.
