---
name: Harmonic response per unit of observation information
does: Bounds the stationary phase correlation of every causal controller from the rate and entropy of noisy samples.
use_when: Long histories are available, diffusion damps a known harmonic, and cumulative record entropy overcharges old data.
kind: bound
field: Stochastic filtering
status: proved
checked: CHECKED by Codex by a posterior projection and cancellation of the sampling-age factor.
source: https://hexagonmath.org/2612.08186v1, Section Information per phase-mixing time, All-history rectification bound and appendix Conditional harmonic energy
found: 2026-12-26
---

## Statement

PROVED. A stationary uniform Brownian phase $\Phi$ with generator $\partial_\phi^2$ is observed at times $nc$ with $c>0$ through addition modulo $2\pi$ of fresh independent noise of law $Q$, independent of the phase path and exogenous seed. The controller sees only the circular observation history, time and independent randomization. For any stationary causal output $h\in[1-\alpha,1+\alpha]$, $0<\alpha<1/2$, at a uniform age in a sampling interval,
\[
|E[h\cos\Phi]|\le\alpha\min\{1,\sqrt{D(Q\Vert U)/c}\}
\]
with $U$ uniform, entropy in nats and arbitrary history length.

## Why it works

Let $z_n$ be the conditional first harmonic just after observation. Prediction multiplies $z_{n-1}$ by $e^{-c}$. Orthogonality of conditional increments and CITED Pinsker give
$M=E|z_n|^2\le e^{-2c}M+2D(Q\Vert U)$. Indeed the update costs at most twice the conditional mutual information, bounded by comparing each translated noise law to uniform and subtracting the predictive divergence. CHECKED age averaging multiplies $M$ by $(1-e^{-2c})/(2c)$, cancelling the stationary denominator exactly. Subtract the mean-one baseline and use Cauchy–Schwarz.

## Limits

The clock is deterministic in the phase time. A trigger depending on the true phase supplies additional information. The bound controls one mean response. Total variation of the whole record could be large. I did not verify the finite-memory achievability constants.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED use only as a diagnostic. Replacing $e^{-c}$ by a conjectured slab damping factor would assume the needed decay. Test for an independent contraction on a known subspace first. No such estimate supplied.
