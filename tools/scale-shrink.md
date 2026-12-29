---
name: Log-determinant smoothing error by joint contraction
does: Translate a convex location-scale objective gap into an error at the mean with no condition-number factor.
use_when: Both mean and covariance are optimized and the entropy bonus could hide smoothing bias.
kind: bound
field: Stochastic optimization
status: proved
checked: CHECKED by Codex by a separate homothety argument with weaker distributional assumptions.
source: https://arxiv.org/abs/2612.39859 §3 Proposition 2 equation 9 and Appendix A.2.1 pp. 29–30
found: 2026-12-26
---

## Statement

PROVED for the paper's elliptical search law, convex differentiable or Lipschitz loss and attained minima. CHECKED in the following form. Let \(f:\mathbb R^d\to\mathbb R\) be convex with minimizer \(x_*\), \(Z\) integrable with mean zero, \(S\) positive definite, \(\beta>0\). For \(L(m,S)=E f(m+SZ)-\beta\log\det S\) assume finite value and finite infimum over all means and positive definite scales. Put \(g=L(m,S)-\inf L\). Then
\[
 f(m)-f(x_*)\le E f(m+SZ)-f(x_*)\le(\sqrt g+\sqrt{\beta d})^2 .
\]

## Why it works

The source controls positive log-eigenvalues by \(\lambda-1-\log\lambda\) at the optimum. CHECKED independently. Contract the entire random point toward \(x_*\) by factor \(1-t\), \(0<t<1\). This gives a competitor with scale \((1-t)S\). Writing \(D=E f(m+SZ)-f(x_*)\), convexity gives \(g\ge tD+\beta d\log(1-t)\). Thus \(D\le g/t+\beta d/(1-t)\). Optimize at \(t=\sqrt g/(\sqrt g+\sqrt{\beta d})\), taking the right limit at zero if \(g=0\). Apply Jensen.

## Limits

Scale floors can exclude the competitor. \(S\) denotes a scale factor, not a covariance. A target error \(\epsilon\) follows from \(g\le\epsilon/4,\ \beta=\epsilon/(4d)\). No check of the score estimator constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for optimizing a finite convex certificate. A dimension growing with cutoff at fixed regularization kills the bound. The Wilson action itself lacks the required global convexity.
