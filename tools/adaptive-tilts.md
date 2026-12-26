---
name: Conditional score limits after adaptive queries
does: Preserve a limiting score law under random stopping by bounding transcript likelihoods for every tilt.
use_when: A global exponential tilt has uniformly tiny one-coordinate conditional log odds.
kind: concentration
field: Percolation and statistical experiments
status: proved
checked: Entropy direction, constant and likelihood restriction by hand (Codex)
source: https://hexagonmath.org/2612.08049v1 Theorem 1(3), §4, pp. 2–4
found: 2026-12-26
---

## Statement

PROVED for cluster and bond counts. CHECKED general form. For each size let $P_0$ be a product of fair bits and $dP_h/dP_0=e^{h\cdot Z}/\mathbb E_0e^{h\cdot Z}$ for a fixed-dimensional score. Suppose under $P_h$ every full one-bit conditional log odds has absolute value at most $d_h$. Use the same adaptive rule with independent seed, querying $\tau$ distinct bits, and let $T$ include seed, indices, answers and stopping. Then
\[
 \|\mathcal L_h(T)-\mathcal L_0(T)\|_{\rm TV}\le d_h\sqrt{\mathbb E_0\tau}/4.
\]
If the unconditional Laplace transforms converge to those of a Gaussian for all fixed real vectors $h$ and the bound tends to zero for each such $h$, the conditional law of $Z$ given $T$ under $P_0$ converges weakly in probability to that Gaussian.

## Why it works

CHECKED. Given the past, tilted success probabilities are mixtures remaining in the same interval. Entropy from a fair bit to log odds $z$ is $\log\cosh(z/2)\le z^2/8$. Pad after stopping and sum under the fair law. Pinsker gives the factor $1/4$. The restricted likelihood is the conditional expectation of the full one, so the conditional Laplace transforms converge in $L^1$. From every subsequence extract simultaneous almost sure convergence for rational tilts. Opposite coordinate tilts give tightness and higher tilts give uniform integrability, identifying all limits.

PROVED application. On an $L\times L$ square torus weight by $q^{\#\mathrm{clusters}}v^{\#\mathrm{open}}$, $q=e^{t/L}$, $v=\sqrt q e^{u/L}$. The two conditional odds are $v,v/q$, giving $d_h=(|t|/2+|u|)/L$.

## Limits

The null product assumption is essential to this version. I did not verify the critical percolation input used for the block approximation or the application to crossings.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Potential falsifier for sparse diagnostics. Compare the actual laws of a fresh reveal under the two hypotheses after the same past. Locality of the action alone gives no small conditional difference after an adaptive history. Untested.
