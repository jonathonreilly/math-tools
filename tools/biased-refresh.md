---
name: Refresh budgeting for biased recursive differences
does: Obtain mean-square contraction for a randomly refreshed estimator despite correlated errors in its increments.
use_when: A stochastic update uses approximate inner solves whose errors need not average away.
kind: bound
field: Bilevel optimization
status: proved
checked: CHECKED the conditional expansion, the constants and the deterministic drift test by hand.
source: https://arxiv.org/pdf/2612.40397v1 §§4 and 6, Lemmas 4.3, 6.2 and 6.5, pp. 17, 30–31 and 33
found: 2026-12-26
---

## Statement

**PROVED** in the setting of Lemma 6.5. Here is its Hilbert-space recursion. Condition on a history fixing the old error $e$, a nonnegative increment variance bound $V$, and nonnegative $q,\sigma$. With probability $0<\theta<1$ refresh, giving an error with conditional second moment at most $2\sigma^2+2q^2$. Otherwise set $e'=e+Z+P$ where, conditionally on this branch and the history, $Z$ is centered, $\mathbb E\|Z\|^2\le V$ and $\mathbb E\|P\|^2\le4q^2$. No independence of $Z,P$ is required. Then
\[
\mathbb E[\|e'\|^2\mid\text{history}]
\le (1-\theta/2)(\|e\|^2+V)
+\frac{\theta}{2}\left(4\sigma^2+20q^2/\theta^2\right).
\]

## Why it works

**CHECKED.** Keep the exact increment at the actual, possibly inaccurate iterates. Only its centered part has zero cross term with the past. Apply Young's inequality to $(e+Z)+P$ with parameter $\alpha=\theta/[2(1-\theta)]$. Then $(1-\theta)(1+\alpha)=1-\theta/2$ and $(1-\theta)(1+\alpha^{-1})\le2/\theta$. Add the refresh term. The resulting error floor has the right scaling. With exact resets to zero and deterministic increments $q$, the stationary error is $q$ times the age since reset, whose second moment is $(1-\theta)(2-\theta)/\theta^2$.

**PROVED.** The source uses the same orthonormal directions at two points. With dimension $d$, $m$ directions, central difference radius $\eta$, uniform batch size $b$ and root-mean-square component Lipschitz constant $L$, the exact variance bound is $V=d^2 L^2\|x-y\|^2/(m b\eta^2)$ under uniform sampling without replacement and independent frames per index. Orthogonality pays $m$ squared terms, and conditional averaging separates direction noise from index variance.

## Limits

Increasing batch size need not improve the biased term. An error in oracle values is amplified by inverse difference radius. The recursion alone gives no optimization rate. I did not check the complete complexity estimates.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** A bound on noisy estimates could assist exploration only. A coherent discretization bias accumulated over many cutoff levels survives resampling, and no stochastic estimate certifies the requested inequality.
