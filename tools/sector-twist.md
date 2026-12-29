---
name: Phase tests for current overlap and hidden winding
does: Lower-bound an overlap or a conditional variance by an observable phase correlation.
use_when: Summing over vertex phases hides the sources of an integer current.
kind: comparison
field: Statistical mechanics
status: proved
checked: Codex checked Parseval normalization, the source shift and the half-turn constant.
source: https://hexagonmath.org/2612.06694v1 §6 phase observations to currents and §8 readout
found: 2026-12-26
---

## Statement

PROVED in §6. Fix a finite oriented graph with retained edges, each carrying $M$ independent fair bits with sums $X_e$. Put $D=\operatorname{div}X$ (out minus in), $p_d=\Pr(D=d)$, $H=h\cdot X$ for a fixed real edge field. Draw independent uniform vertex phases in turns. On each bit coordinate of $e=(u,v)$ observe conditionally independent $y$ with density $1+\cos(2\pi(y-\theta_v+\theta_u-th_e))$ on the unit circle. For any observation test $|U|\le1$ and $s=\delta_a-\delta_b$,
$$|\mathbb E_t[U e^{-2\pi i(\theta_b-\theta_a)}]|\le\sum_d\sqrt{p_dp_{d+s}}.$$
For the observation density $P_t$ averaged over phases,
$$\|\partial_tP_t\|_1\le4\pi\sqrt{\mathbb E\operatorname{Var}(H\mid D)}.$$
A bounded-by-one test whose expectation changes by at least one over half a turn therefore forces the variance average to be at least $1/(4\pi^2)$. Random masks independent of the phases can be conditioned upon, retaining the mask in the conditioning and averaging over masks.

## Why it works

CHECKED. Expand the square root amplitude using $(1+e^{2\pi i(y-g)})/\sqrt2$ for signal $g$. Group its binary Fourier terms by divergence into $f_d$. Orthogonality gives $\|f_d\|_2^2=p_d$ and $P_t=\sum|f_d|^2$. The inserted character pairs sectors differing by $s$, so apply Cauchy–Schwarz. Rephase each $f_d$ by $e^{2\pi it\mathbb E(H\mid D=d)}$. The density is unchanged and the total squared derivative norm of the amplitudes is exactly $4\pi^2\mathbb E\operatorname{Var}(H\mid D)$. Differentiate the squares.

## Limits

The change of expectation is an input, as is extraction of independent counts from an interacting model. The proof uses an abelian character expansion and a positive square. No check here of continuum extraction or of the full phase-transition claim.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, rejected as a sufficient estimate. A block diagonal transfer matrix with a second neutral eigenvalue arbitrarily close to the top can have zero twist response. A charged-sector test can still diagnose the blind spot.
