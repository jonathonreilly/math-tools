---
name: Band-limited sampling with shared vacancies
does: Replace complementary densities by balanced grid heights with a one-sided lag error paid only at the ends.
use_when: Separate convolution preserves positivity but truncating the grid loses both masses.
kind: comparison
field: Fourier analysis and extremal combinatorics
status: proved
checked: Codex checked endpoint cancellation, vacancy symmetry and the lag subtraction by hand.
source: https://hexagonmath.org/2612.07534v1 §8, equation (8.2), pp. 17–19
found: 2026-12-27
---

## Statement

**PROVED** Set I=[−1,1], 0≤h≤1_I with ∫h=1, g=1_I−h, C_h(y)=∫h(t)g(t+y)dt. Use any even probability density K=O((1+|x|)⁻³) with Fourier support [−1/2,1/2] or smaller in cycles per unit. Set δ=2/n, x_j=−1+δ(j+1/2), K_δ=K(·/δ)/δ, p_j=(h*K_δ)(x_j), q_j=(g*K_δ)(x_j), r_j=1−p_j−q_j for 0≤j<n. There is a balanced grid step h′, even if h is even, with
\[
 C_{h'}(kδ)\le(C_h*K_δ*K_δ)(kδ)+D-δ\sum_{j<|k|,\ j\ge0}r_j,\qquad |k|<n,
\]
where D=δΣ_{0≤j<n}r_j ≤ δ∫floor(|x|+1/2)K(x)dx.

## Why it works

**CHECKED** On the full integer grid each sampled mass is one after multiplying by δ. The product of the two smoothed factors shifted by kδ has Fourier support out to 1/δ and vanishes at the endpoints by continuity. Periodization thus samples its integral exactly. Drop the positive terms off the grid. The two missing masses total D. If their shares are τ and 1−τ add τr_j to p_j and (1−τ)r_j to q_j (arbitrary shares if D=0). The product increase is at most τr_j+(1−τ)r_{j+k}. The two sums over valid pairs are equal by reflection. This saves |k| end vacancies. The vacancy at j is the sum of kernel tails beyond j+1/2 and n−j−1/2, giving the floor integral by summation.

## Limits

**ARGUED** The saving vanishes at zero. Binary rounding is separate. The optimized kernel constants and finite small grids were not checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A signed character expansion lacks the positivity needed to discard exterior products.
