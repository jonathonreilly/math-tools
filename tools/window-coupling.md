---
name: Recovering a local law from mean-square coupling over all labels
does: Converts a global coupling into a pointwise law estimate with a square-root window penalty.
use_when: An error bound is averaged across a population and the target is a single deterministic label.
kind: local-to-global
field: Mean-field probability
status: proved
checked: CHECKED by Codex a discretely normalized version, including a sharp example for the coupling term.
source: https://arxiv.org/pdf/2612.40992v1 Theorem 3.22 pp. 23–24, §5.3 (50)–(51) pp. 42–44
found: 2026-12-26
---

## Statement

**PROVED** for continuous localized weights in the particle setting. **CHECKED** discrete version. Let $X_i,Y_i$ be coupled random elements of a metric space $(E,d)$, $1\le i\le N$. Assume $Y_i$ are independent with laws $\mu_{t_i}$ indexed by deterministic labels in another metric space with metric $r$, and $N^{-1}\sum_i\mathbb E d(X_i,Y_i)^2\le \eta$. Let $W_1(\mu_s,\mu_t)\le Lr(s,t)$ with finite first moments. For a test $\phi$ with sup norm $M$ and Lipschitz constant $H$ and nonnegative deterministic weights summing to one on labels within $\epsilon$ of $t$, one has
$$\mathbb E\left|\sum_i w_i\phi(X_i)-\mu_t(\phi)\right|
\le HL\epsilon+(H\sqrt{N\eta}+M)\|w\|_2.$$
For $i/N$ on $[0,1]$ and $1/N\le\epsilon\le1$, use equal weights on the window. It contains at least $\lfloor N\epsilon\rfloor$ labels even at the ends. For $\eta+1/N\le1$, $\epsilon=(\eta+1/N)^{1/3}$ yields error $O((\eta+1/N)^{1/3})$.

## Why it works

**CHECKED.** Compare with the same weights on the independent copies. Cauchy–Schwarz gives the first term involving $\|w\|_2$. Independence bounds the variance of the new sum by $M^2\sum w_i^2$. Replace the means by the target using the label modulus. This discrete normalization removes the mass quadrature error paid for continuous weights in the paper.

## Limits

Concentrate all error on $k$ labels with $Y_i=0$ and $X_i=\sqrt{N\eta/k}$ there, zero elsewhere. The equal-weight window selecting those $k$ attains the coupling term with $\phi$ the identity clipped above that amplitude and below zero. Without regularity no shrinking neighborhood identifies the target law. I did not check the existence theory for the full Hilbert-space stochastic system.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Recovering a chosen phase from an averaged statement would need a metric on labels and a uniform continuity bound on the phase laws. A jump at a phase boundary kills this step, and control of each bounded test still leaves spectral multiplicity open.
