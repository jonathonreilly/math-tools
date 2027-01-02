---
name: Integrating a Gaussian bulk separately for each exceptional count
does: Reduce the evidence with rare exceptional features to count weights and a scalar mixing integral with a small Gram determinant.
use_when: Exchangeable features compete for a common residual and the exceptional ones can change the bulk variance.
kind: comparison
field: Bayesian learning
status: conditional
checked: CHECKED by hand, conditional Gaussian integration and the support qualification for S16
source: https://arxiv.org/pdf/2612.35680v1 supplement §§S2–S3.1, PDF pp. 8–10, S8–S18
found: 2026-12-26
---

## Statement

PROVED within the surrogate of [S8–S11](https://arxiv.org/pdf/2612.35680v1#page=9). Fix width \(N\), outputs \(y\in\mathbb R^P\), noise variance \(T>0\), precision \(\lambda>0\), \(K\succeq0\). For each of \(N\) independent slots use the sum of two positive feature measures, a bulk \(p\,\mathcal N(0,K)\) and an exceptional measure \(\nu\) of finite mass on \(\mathbb R^P\). Use independent standard normal coefficients on features divided by \(\sqrt{\lambda N}\), plus independent Gaussian noise. The evidence contribution with exactly \(m\) exceptional labels is
\[
 {N\choose m}p^{N-m}\mathbb E_Q\!\left[\phi_A(y)
 \int \exp\{\tfrac12 b^t(I+M)^{-1}b-\tfrac12\log\det(I+M)\}\,d\nu^m\right].
\]
Here \(NQ\sim\chi^2_{N-m}\) (zero for \(m=N\)), \(A=TI+QK/\lambda\), \(\phi_A\) is the centered Gaussian density with covariance \(A\), \(C\) has the scaled exceptional columns, \(M=C^tA^{-1}C,\ b=C^tA^{-1}y\). The factor \(p\) tracks bulk mass explicitly. The paper drops the bulk exclusion and takes \(p=1\).

## Why it works

CHECKED by conditioning on the bulk coefficients first. The bulk covariance only sees their squared norm. Integrating the remaining coefficients adds \(CC^t\). Dividing the two Gaussian densities gives the formula by the determinant lemma and inverse update. Keep the integral separate for each count. A large exceptional reward can move its maximizer.

## Limits

ARGUED for actual neural features. Neither exponential rarity nor Gaussian closure nor the saddle approximation is certified here. CHECKED S16 needs trial laws supported on the restriction in S11. For zero reward and an exceptional set of prior mass below one, using the unrestricted prior gives the false lower bound \(\log\nu(\mathbb R^P)\ge0\) when \(\nu\) is that restriction. Truncate and normalize, or explicitly change the surrogate. I did not test fits.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed as a direct substitution. Neighboring plaquettes share links and cube constraints. Independent Gaussian slots also pass the abelian comparison and give no signed control of the two logarithms.
