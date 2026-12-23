---
name: Common convex-order minorant from shared diffusion
does: Find one law dominated by several centered inputs with an additive Gaussian entropy budget.
use_when: Overlapping normalizations share Euclidean coordinates but have different covariance references.
kind: comparison
field: Gaussian inequalities
status: proved
checked: Dec 18 scan tested opposite half-lines
source: 2612.29273v1 [Thomas A. Courtade, Theorem 1, Corollary 2 and Lemma 6](https://arxiv.org/html/2612.29273v1) [2026-12-18 L226–238](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L226-L238)
found: 2026-12-18
---

## Statement

For finitely many centered laws $\mu_i$ on $\mathbb R^n$ and $\Sigma_i\succeq\Sigma_0\succ0$, some $\omega\preceq_{\rm cx}\mu_i$ for every $i$ satisfies $D(\omega\|\gamma_{\Sigma_0})\le\sum_i D(\mu_i\|\gamma_{\Sigma_i})$, with centered Gaussian references. Thus upper semicontinuous log-concave $g_i$ of finite positive reference integral and zero first moment satisfy $\int e^{a\cdot x}\prod g_i\,d\gamma_{\Sigma_0}\ge\prod\int g_i\,d\gamma_{\Sigma_i}$ for every $a$.

## Why it works

Choose the common diffusion covariance below every transported one by minimizing squared distance of the square root to identity. Complete with private noise and condition on the shared noise.

## Limits

Opposite half-line indicators give zero against $1/4$ without centering.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Recheck centering after boundary conditioning and zero-mode removal. Even a good denominator needs numerator control.
