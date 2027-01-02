---
name: Gaussian imputation with a quadratic contamination price
does: Embed partially observed data into a full Gaussian contamination model with a second-order penalty for a misplaced center.
use_when: The clean mask is independent of the sample but dependencies among its coordinates are arbitrary.
kind: comparison
field: Robust statistics
status: proved
checked: CHECKED by Codex by factoring the density ratio for each mask and averaging its logarithm.
source: https://arxiv.org/pdf/2612.36050v1 Lemma 5.8 and Corollary 5.9, p. 40
found: 2026-12-26
---

## Statement

PROVED. Let $X\sim N(\mu,I_d)$. Conditional on $X$, the law of a binary mask is $(1-\epsilon)\pi+\epsilon\eta_X$ where $0\le\epsilon\le1$, $\pi$ is fixed and $\eta_X$ arbitrary. Replace missing entries by corresponding coordinates of an independent $N(c,I_d)$ for fixed $c$. Set $q_i=\pi(M_i=1)$ for the event of revelation, $\nu_i=c_i+q_i(\mu_i-c_i)$. The completed law contains a component $N(\nu,I_d)$ with mass at least
$$(1-\epsilon)\exp\left(-\tfrac12\sum_i q_i(1-q_i)(\mu_i-c_i)^2\right).$$
The leftover mass is at most $\epsilon+\frac12\sum_i q_i(\mu_i-c_i)^2$.

## Why it works

CHECKED. For the independent-mask part the conditional shift from $\nu$ is $\delta_i=(M_i-q_i)(\mu_i-c_i)$. The density ratio against the target is the mean of $\exp((x-\nu)\cdot\delta-\|\delta\|^2/2)$. Jensen kills the linear term and only the trace of the shift covariance remains. Subtract the resulting positive Gaussian subdensity and normalize any nonzero remainder.

## Limits

ARGUED. Correlated Gaussian coordinates would change conditional covariances after filling. Estimating the original mean requires undoing the $q_i$ scaling, which may be singular. I did not check the preliminary estimator or sample complexity.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested on a Gaussian fluctuation decomposition with common covariance. Check whether the total whitened shift variance stays bounded at fixed physical side. Independent order-one errors in growing dimension make the floor exponentially small. The mechanism by itself is insensitive to the gauge group.
