---
name: Destroying isolated contacts by aligned frequencies
does: Preserve finitely many measurements and lower a maximal overlap by annihilating the jets of its linear variation.
use_when: The active shifts are finite and both factors have slack on overlapping intervals.
kind: rigidity
field: Variational analysis
status: proved
checked: Codex checked the dimension count, correlation sign and off-contact estimate by hand.
source: https://hexagonmath.org/2612.07534v1 §7.2, Theorem 1.6 and Corollary 7.2, pp. 15–16
found: 2026-12-27
---

## Statement

**PROVED** On I=[−1,1] take measurable 0≤h≤1_I of integral one, analytic on finitely many pieces with analytic extensions to their closed intervals. Let C_h(y)=∫h(t)(1_I−h)(t+y)dt and M=max C_h. At an L∞ local minimum, even with any fixed finite list of prescribed integrals against L¹ functions, either C_h=M on a nondegenerate interval, or some maximizing y has almost no t with both h(t),h(t+y) strictly between zero and one. The same conclusion holds under even symmetry.

## Why it works

**CHECKED** Otherwise the contact set K is finite, M−C_h ≥ c dist(·,K)^J on [−2,2] by piecewise analyticity, and a smooth nonnegative cutoff χ inside the slack region has A_χ(y)=∫χ(t)χ(t+y)dt>0 on K. For l extra measurements choose J|K|+2+l arbitrarily high, mutually separated frequencies simultaneously near multiples of 2π at all contacts, by simultaneous approximation. For every unit real coefficient vector b, ψ=χΣ b_i cos(θ_i t) has uniformly positive A_ψ on K. The nonoscillatory terms give at least A_χ/4 and all others vanish uniformly as gaps grow. Impose zero mass, the l constraints and jets of orders 0 through J−1 of L_ψ(y)=∫ψ(t)[1_I(t+y)−h(t+y)−h(t−y)]dt at K. One dimension remains. Then C_{h+εψ}=C_h+εL_ψ−ε²A_ψ falls strictly near K because |L_ψ|≤B dist^J, and away by compact slack. For symmetry choose χ even.

## Limits

**ARGUED** The simultaneous positivity is on a fixed finite-dimensional sphere. A continuum of active shifts or no overlapping slack defeats the construction. No numerical minimum is needed or checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, an untested diagnostic for extremal closures based on finitely many loop constraints. It requires a favourable second variation on a large space of admissible perturbations. Check that sign and reflection positivity first.
- Erdős minimum overlap (2026-12-27) — PROVED, rules out fractional piecewise analytic optima with isolated contacts even after finite linear restrictions.
