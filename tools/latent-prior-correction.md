---
name: Correcting a weighted design prior after Gaussian augmentation
does: Retain a projection-only model score and restore the latent conditional with one prior-density ratio.
use_when: Augmentation gives a changing weighted Gram matrix and a convenient prior depends on those same weights.
kind: computation-to-proof
field: Bayesian spline regression
status: proved
checked: CHECKED by Codex by integrating the Gaussian and balancing the latent transition in fixed coefficient coordinates.
source: https://arxiv.org/pdf/2612.36070v1 §§2.3–2.4, 3.3, 4.1–4.2, pp. 5, 9 and 11–12, (19)–(21)
found: 2026-12-26
---

## Statement

PROVED (fixed-coordinate version). Fix positive $g$, a model with $p$ coefficients, and a latent augmentation with conditional likelihood proportional to $\exp(-\|y_s-X_s\beta\|^2/2)$ in whitened coordinates. Require full column rank, $G_s=X_s^TX_s$, proper joint target proportional to $L(y,s\mid\beta)N(\beta;0,gG_s^{-1})$ times remaining model and hyperparameter factors independent of $s$ at fixed model and $g$. Use the same coefficient measure throughout. Write $u=g/(1+g)$, $P_s=X_sG_s^{-1}X_s^T$.

At fixed $s$, if the likelihood constant is common to competing models, the collapsed log score up to a common term is
$$-\tfrac p2\log(1+g)+\tfrac u2\|P_sy_s\|^2.$$
At fixed $\beta$ propose $s'$ from the normalized $L(y,\cdot\mid\beta)$. Accept with probability
$$1\wedge\sqrt{\det G_{s'}/\det G_s}\exp[-\beta^T(G_{s'}-G_s)\beta/(2g)].$$

## Why it works

CHECKED. Marginal covariance $I+gP_s$ has determinant $(1+g)^p$ and inverse $I-uP_s$. At fixed $g$, adding one nested spline direction thus costs $\log(1+g)/2$ in log score before the fit gain. Draw coefficients conditionally again before updating the latents. In detailed balance the two likelihoods appear on both sides, leaving only the prior ratio. A Gaussian draw uses mean $uG_s^{-1}X_s^Ty_s$ and covariance $uG_s^{-1}$.

## Limits

ARGUED. The target includes the latent-dependent prior. Whitening constants that vary with $s$ must stay in the proposal. Centering must preserve a common coefficient measure or include its Jacobian. A transition preserving a conditional law is not generally an independent sample from it, despite the wording on p. 12. The mixture approximations, reverse block probabilities and reported numerical accuracy were not checked.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct gap estimate. A field-dependent Gaussian reference changes the normalized density. Compare the log-determinant and quadratic corrections on the two periodic volumes before trusting any cancellation.
