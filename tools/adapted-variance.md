---
name: Noise sensitivity of an adapted equilibrium
does: Detect input dependence hidden by a constant deterministic output while retaining population heterogeneity.
use_when: An equilibrium cancellation removes a causal path but the fluctuation dynamics still depend on the input.
kind: comparison
field: Stochastic dynamical systems
status: conditional
checked: CHECKED the total-variance expansion and a scalar example by hand.
source: https://arxiv.org/pdf/2612.37209v1 §§4–6, Props. 2–4, pp. 5–7
found: 2026-12-28
---

## Statement

PROVED conditional on the moment expansion below. For additive noise $dX=F(X,u,\theta)dt+\sigma G\,dW$, use a stable equilibrium $x^*$ with Hurwitz Jacobian $J$ and $C^3$ drift near it, for the input values compared. Let
$$JP+PJ^\top=-GG^\top,\qquad m=-\tfrac12J^{-1}D^2F[P],$$
where the Hessian in each component contracts with $P$. Assume conditional stationary mean $x^*+\sigma^2m+o(\sigma^2)$ and covariance $\sigma^2 P+o(\sigma^2)$. For population pooling require the mean expansion in $L^2(\theta)$ and covariance in $L^1(\theta)$, with square-integrable $x^*,m$.

If $x_v^*=b(\theta)$ is input-independent but $P_{vv}$ differs at two inputs, the corresponding conditional laws differ for sufficiently small positive noise. If $\theta$ is independent of the input, the pooled laws differ whenever the two values of
$$\mathbb E_\theta P_{vv}+2\operatorname{Cov}_\theta(b,m_v)$$
differ. Interpret input comparisons on the support of the experiment.

## Why it works

CHECKED. Add the expected conditional variance to the variance of the conditional mean and keep both terms of order $\sigma^2$. In $dX=-u(X-b)dt+\sigma\,dW$, $u>0$, the variance is exactly $\sigma^2/(2u)$ although the mean is fixed. For a graph screen use $P=\int_0^\infty e^{tJ}GG^\top e^{tJ^\top}dt$. With diagonal noise covariance, no common noisy ancestor forces a zero entry by expansion in directed walks. Correlated noise requires checking linked pairs of ancestors.

## Limits

CITED small-noise approximation. Weak convergence alone does not control the moments or justify averaging remainders. The extra integrability assumptions above make that step explicit. A stable linearization by itself does not choose a global stationary phase. No general graphical Markov theorem was established. I did not check the simulations.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A constant mean plaquette would not certify a fixed law or a bound on the transfer trace.
