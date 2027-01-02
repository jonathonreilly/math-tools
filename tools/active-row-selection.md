---
name: Collapsed model moves on state-dependent logistic rows
does: Compare covariate groups by Gaussian determinants without matching parameter dimensions across models.
use_when: A hidden state selects which Bernoulli regressions contribute at each time.
kind: comparison
field: Bayesian statistics
status: conditional
checked: Codex rederived the Gaussian integral and checked detailed balance at a model-size boundary. Simulations not repeated.
source: https://arxiv.org/pdf/2612.36668v1 Appendices A–C pp. 25–34, (S2)–(S6) and C.1–C.5
found: 2026-12-28
---

## Statement

CITED Pólya–Gamma identity, PROVED Gaussian integration. Condition on a hidden path and keep just the active rows of each Bernoulli logit component. For occupancy with no false positives, use all initial rows, persistence after presence, colonisation after absence, and detection only during presence. Let \(\kappa=y-1/2\) on these rows. For an included design \(X\) with coefficients \(N(\alpha,\Sigma)\), \(\Sigma>0\), and fixed diagonal latent weights \(\Omega\), set
\[
 Q=X^T\Omega X+\Sigma^{-1},\quad b=X^T\kappa+\Sigma^{-1}\alpha .
\]
Across models with the same active rows the integrated augmented likelihood is proportional to
\[
 |\Sigma|^{-1/2}|Q|^{-1/2}
 \exp((b^TQ^{-1}b-\alpha^T\Sigma^{-1}\alpha)/2).
\]
After a model move redraw the coefficients from \(N(Q^{-1}b,Q^{-1})\). Update hidden states with the original Bernoulli likelihood marginalizing the augmentation, then refresh the weights on the new active rows from \(\mathrm{PG}(1,X_i\beta)\).

## Why it works

CHECKED complete the square in \(\kappa^TX\beta-\beta^TX^T\Omega X\beta/2\) plus the Gaussian log prior. The varying Gaussian normalization cancels the integral's dimension factor. For \(D\) candidate groups and a \(\mathrm{Beta}(1,h)\) inclusion-probability prior with \(h>0\), an add at size \(d\) has prior ratio \((d+1)/(D-d-1+h)\). With uniform choices within a move type and add/delete probabilities \(a_d,b_d\), multiply the likelihood ratio by
\[
 \frac{D-d}{D-d-1+h}\frac{b_{d+1}}{a_d}.
\]
Use the reciprocal for the reverse. A symmetric swap keeps just the likelihood ratio.

## Limits

CHECKED Appendix C.1 needs matched forward and reverse move-type probabilities or this extra factor. Choosing uniformly among feasible types changes the ratio at a boundary. For \(D=2,h=1\) and equal likelihoods the empty set has mass \(1/3\) and a particular singleton \(1/6\). Uncorrected flows are \(1/6\) versus \(1/18\). Holding on infeasible attempts with equal nominal add and delete probabilities avoids this problem. The paper does not specify enough to infer how its code handled the boundary. Numerical selection performance is tested only.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. The scalar logistic mixture is not a decoupling identity for the Wilson trace.
