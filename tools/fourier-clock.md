---
name: Phase removal by a Fourier energy median
does: Turns a dispersive evolution with an unknown scalar phase into a pure multiplier by choosing an equivariant time origin.
use_when: A one-sided continuous spectrum evolves by a known monotone phase plus a time-dependent scalar phase.
kind: construction
field: Integrable PDE
status: proved
checked: CHECKED by Codex for continuity, equivariance and the return to the time slice
source: https://arxiv.org/pdf/2612.41256#page=73 (§13, Lemma 13.1 and (13.2)–(13.3), pp. 73–74)
found: 2026-12-26
---

## Statement

**PROVED.** On nonzero $\beta\in L^2(0,\infty)$ there is a continuous real $\tau$ satisfying $\tau(\omega e^{it\lambda^2}\beta)=\tau(\beta)+t$ for $t\in\mathbb R$, $|\omega|=1$. For a two-sided flow whose continuous coordinate obeys $\beta_t=\omega_t e^{it\lambda^2}\beta_0$, put $b=e^{i\tau\lambda^2}\beta_{-\tau}$ with $\tau=\tau(\beta_0)$, or $b=0$ at zero. Then $b_t=e^{it\lambda^2}b_0$. Continuity of this last construction away from zero requires joint continuity of the flow in time and data.

## Why it works

Set $h(\lambda^2)=\beta(\lambda)/\sqrt{2\lambda}$, zero on the negative half-line. Take the median of $|\widehat h|^2ds$ with unitary Fourier convention $e^{-isx}$. **CITED** Hardy boundary uniqueness excludes an open interval of zeros. **CHECKED** substitution preserves the norm. The energy densities converge in $L^1$ under $L^2$ perturbations by Cauchy–Schwarz, so distribution functions converge uniformly and the unique median is continuous. Modulation translates that median. The reference instant $t-\tau(\beta_t)$ is fixed along the trajectory. Norm preservation gives continuity of $b$ at zero.

## Limits

No continuous clock at zero and no such real clock on periodic orbits. Two-sided spectra can have a median plateau. The full inverse transform, including its singular data, was not verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use for a positive imaginary-time contraction. A time shift of a Fourier density needs unitary modulation and supplies no decay.
