---
name: Recovering a Green kernel by saturation of a common clock
does: Recover cross responses and bound their errors from diagonal energy budgets on one filtration.
use_when: Nested projections give a positive matrix increment dominating a measured scalar response.
kind: rigidity
field: Probability and potential theory
status: proved
checked: Codex checked the partition limit, residual estimate and projection hypothesis by hand.
source: https://hexagonmath.org/2612.07529v1 §3, pp. 2–3, identities (A) and (C)
found: 2026-12-27
---

## Statement

**PROVED** Exact case. **CHECKED** Quantitative form. Let R(0)=0 be a real symmetric matrix path on [0,T], and h absolutely continuous with square-integrable derivative −r. Assume on every interval [a,b] with a < b
\[
 R(b)-R(a)\succeq (h(a)-h(b))(h(a)-h(b))^T/(b-a).
\]
Then E(t) = R(t)−∫₀ᵗ rrᵀ is positive semidefinite and increasing in that order. In particular |E_{ij}| ≤ √(E_{ii}E_{jj}) and the operator norm is at most Σ E_{ii}. Equality of the diagonals of R and the integral identifies the whole matrix. Apply on every finite set for a kernel.

## Why it works

**CHECKED** Sum the inequalities on nested equal subdivisions of any interval. The lower matrix is the integrated outer product of the cell averages of r, which converge in L² by approximation with continuous functions. Pass to the limit and use the two-coordinate minors. A source of the premise is nested decreasing orthogonal projections P_t, with R_{ij}(t) = ⟨f_i,(P₀−P_t)f_j⟩. If h_i(a)−h_i(b) = ⟨f_i,v_{ab}⟩ with v_{ab} in ran(P_a−P_b) of squared norm ≤ b−a, project before Cauchy–Schwarz. In the paper the difference of equilibrium potentials has exactly this energy in capacity time. Smooth point masses first and take the continuous Green difference off the trace.

## Limits

**CHECKED** Individual diagonal errors bounded by ε can cost dimension times ε for a coherent residual ε11ᵀ. Diagonal equality without the matrix inequality has no such implication. I did not check the lattice hittability estimates or the external Brownian recovery theorem.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, worth testing on nested conditional expectations exposing a cut. Project a whole family of centred boundary observables onto one innovation per reveal and measure the summed residual, including representation multiplicities. A second independent channel with order-one unresolved variance kills rank one. A proof still needs a uniform trace budget and a group-sensitive estimate. Open.
