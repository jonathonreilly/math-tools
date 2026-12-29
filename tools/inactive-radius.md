---
name: Integrating out a diagonal inactive penalty
does: Convert latent Gaussian precision thinning into an explicit nonnegative loss defect.
use_when: Discarded coordinates enter a normal mixture only through their squared radius times total precision.
kind: comparison
field: Bayesian quantile regression
status: proved
checked: CHECKED by Codex by rescaling the scalar integral and bounding the odds ratio
source: https://arxiv.org/pdf/2612.40790 Prop. 1, (44)–(46) and App. A, Lemma A.1
found: 2026-12-26
---

## Statement

PROVED. Let $0<\tau<1$, $\theta>0$, $e_i$ be the $n$ active residuals and $h=\|\beta_I\|_2$ the inactive radius. In the asymmetric Laplace mixture use factors proportional to
$$e^{-(\tau-1/2)e_i/\theta}\int_0^\infty u^{-1/2}\exp(-(e_i^2+h^2)/u-u/(16\theta^2))\,du,$$
with normalization independent of $h$. Relative to $h=0$ the product is multiplied by $e^{-\Delta}$ with
$$0\le\Delta=\frac{\sum_i(\sqrt{e_i^2+h^2}-|e_i|)}{2\theta}\le nh/(2\theta).$$
Thus under any fixed prior with finite positive evidences, the new odds of alternatives against a reference model are at most their old odds divided by the reference conditional posterior mean of $e^{-\Delta}$.

## Why it works

CHECKED. The integral at $a=e_i^2+h^2$ is $4\theta\sqrt\pi\,e^{-\sqrt a/(2\theta)}$ by the half-order Gaussian mixture identity. The Euclidean triangle inequality gives the bound. Alternative evidences can only decrease. Keep the exact multiplicative factor for the reference evidence.

## Limits

ARGUED. This compares the modified target with the active likelihood. It does not certify the full original design likelihood or the sampler mixing rate. I did not verify the high-dimensional selection hypotheses.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use. A cost per residual times the number of sites loses the required uniformity.
