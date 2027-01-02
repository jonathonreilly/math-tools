---
name: Entanglement witness from a single return probability
does: Certify internal entanglement from binary rotation data without resolving the full state.
use_when: A preparation can be reversed and the generator splits across two physical subsystems of unequal spin.
kind: bound
field: Quantum metrology
status: proved
checked: Codex checked the separable ceiling and both zero-angle limits by hand, not the experimental inference.
source: https://arxiv.org/pdf/2612.35973v2 pp. 10–11 Eqs. (7)–(8), Supplement pp. S23–S25 Eqs. (S108)–(S113)
found: 2026-12-26
---

## Statement

PROVED using CITED Fisher inequalities. For systems with angular momenta $L,S$ in units $\hbar=1$, encode $\theta$ by $e^{-i\theta(L_n+S_n)}$ about a fixed unit direction. At any operating point with $0<P<1$, let $P(\theta)$ be the probability of one outcome of a fixed binary measurement, including any parameter-independent readout circuit. Every state separable across these two factors satisfies
$$
F_C=P'^2/[P(1-P)]\le4(L^2+S^2).
$$
For an orbital $L=2$ and electron spin $S=1/2$, a lower bound above 17 witnesses entanglement. In positive gain units relative to $2J=5$ this means exceeding $10\log_{10}(17/5)$ dB.

## Why it works

CHECKED. On pure products the generator variance adds and each component variance is bounded by its squared spin. Use the pure-state QFI identity, convexity under mixing, and classical information bounded by QFI (CITED). If $\psi=U\psi_0$, reverse $U$ after encoding and test for $\psi_0$. The ideal probability is $1-\theta^2\mathrm{Var}_\psi(J_n)+O(\theta^4)$, so the binary information tends to four times the variance. A constant visibility multiplier $0<A<1$ instead makes the limit zero. The optimal operating point then needs a finite-angle test.

## Limits

The theoretical ceiling is independent of the twisting dynamics. A lower confidence limit on the optimized information depends on the response model and angle calibration. The paper uses a binomial fit with a calibrated branch choice. Its supplement minimizes the negative of the main-text gain in dB. No raw-data or coverage check here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A high generator variance bounds a moment from below and does not exclude spectral support arbitrarily near zero.
