---
name: Extreme Fourier modes isolate positive histories
does: Lower-bound a phase-averaged interference intensity by a collision probability.
use_when: Paired paths carry the mean of two binary labels at every independently phased event.
kind: bound
field: Quantum dynamics
status: proved
checked: Codex checked frequency uniqueness, clock normalization and a failure for ternary labels by hand.
source: https://arxiv.org/pdf/2612.35630v1 p. 3 (8)–(10), p. 8 (17)–(20), S2.3–5
found: 2026-12-26
---

## Statement

PROVED. Conditional on other randomness, for a finite number $m$ of events let
$$C(J)=\sum_{\sigma,\tau\in\{\pm1\}^m} A_{\sigma\tau}\exp(iJ\cdot(\sigma+\tau)/2),\qquad A_{\sigma\sigma}=p_\sigma\ge0,\quad \sum p_\sigma=1.$$
For independent uniform angles on $[0,2\pi)$ independent of the coefficients,
$$\mathbb E_J|C|^2\ge\sum_\sigma p_\sigma^2.$$
Averaging further gives at least $(\mathbb E p_{\text{all }+})^2$, even with random $m$. In the paper's circuit, start with uniform diagonal bath populations, independently twirl each qubit bond by charge-preserving Haar gates at rate 2, sample the origin at independent Poisson rate $\lambda$ and use the binary charge histories. Then $\mathbb E p_{\text{all }+}$ is the survival probability for unit-rate symmetric exclusion with killing $\lambda$ times the occupation at the origin.

## Why it works

CHECKED. Orthogonal projection onto the characters with no zero frequency isolates the diagonal. To average just one record, the two unequal occupations mix with probability $1/2$ per gate, so a bond exchanges at rate one. Each successful projection erases occupied configurations, giving the negative diagonal killing term after averaging the clock. This avoids a two-copy gate calculation.

## Limits

CHECKED. With labels $-1,0,1$, the zero diagonal frequency also gets a contribution from $(-1,1)$. The isolation argument fails there. Fixed phases, typical samples and upper bounds require further input. No mobile-impurity approximations checked.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. The Wilson integral has correlated group variables. Test a proposed independent phase decomposition on two adjacent plaquettes sharing a link. If charges can recombine to the same frequency, the one-history projection fails.
