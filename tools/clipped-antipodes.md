---
name: Saturated coordinates in an antipodal collision
does: Force two equal continuous readouts on a cube at inputs separated in many coordinates.
use_when: A finite list of real summaries is used to reconstruct a high dimensional stationary law.
kind: counterexample
field: Topology and information theory
status: proved
checked: Codex checked the clipping map, stationarity and total variation formula by hand.
source: https://hexagonmath.org/2612.07525v1 §4.1 equation (8) and §4.3, pp. 6 and 9
found: 2026-12-27
---

## Statement

**PROVED** For continuous T from [−1,1]^N to ℝ^d with 0 ≤ d < N, some x satisfies T(x) = T(−x) and at least N−d of its coordinates have modulus one. In particular let m ≥ 1, N = 2^{m−1}. On binary contexts is of length m, with first bit i and suffix s, set P_x(1|is) = 1/2 + (−1)^i x_s/4. The two stationary laws at a collision have total variation distance ≥ (N−d)/(2N) on blocks of length m+1 while agreeing on every m-block.

## Why it works

**CHECKED** Choose N vectors v_i in ℝ^{d+1} with any d+1 independent, for example distinct Vandermonde rows. On the unit sphere divide each dot product v_i·u by the (d+1)st smallest absolute dot product, then clip to [−1,1]. The divisor is positive, even and continuous, including at ties. The resulting x(u) is odd and has at most d unsaturated coordinates. **CITED** Borsuk–Ulam gives a zero of T(x(u))−T(x(−u)). **CHECKED** Incoming probabilities to each context sum to one. Conditional Bernoulli distances are |x_s|/2, whose uniform average is Σ|x_s|/(2N).

## Limits

**ARGUED** For a whole response surface one must independently approximate it by d continuously varying coefficients. Matching these gives at most twice the uniform approximation error. The paper’s piecewise polynomial approximation in §4.2 is a separate analytic step I have not fully checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, falsification test for a finite list of block observables. A collision matters only if the desired pressure changes and both laws remain admissible. The Wilson family need not contain such a cube. No such separation established.
