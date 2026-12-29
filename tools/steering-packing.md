---
name: A positive kernel bound with imperfect orthogonality
does: Bound total weights of dominated quantum states from a scalar packing kernel and an overlap error.
use_when: Orthogonality is available only approximately on a conflict graph and the state dimension cannot enter the estimate.
kind: bound
field: Quantum control and coding theory
status: proved
checked: CHECKED by Codex by retaining the finite error in the quadratic inequality
source: https://doi.org/10.5281/zenodo.25655941 §6 Lemma 3 pp. 10–11, equations (49)–(53)
found: 2026-12-26
---

## Statement

PROVED, with the finite error retained here. Suppose 0≤τ_i≤ρ for finitely many positive matrices, T=trρ>0, W=Σ trτ_i and G_ij=tr(√τ_i√τ_j). Let L be a real symmetric matrix with L−f₀11ᵀ positive semidefinite, f₀>0, diagonal ≤f₁, and off-diagonal entries ≤0 outside a set E of ordered pairs. If L_ij≤b on E with b≥0 and Σ_E G_ij≤ε then
\[
f_0 W^2\le T(f_1W+b\epsilon).
\]

## Why it works

CHECKED. Operator monotonicity gives tr(√τ_i√ρ)≥tr τ_i. By Hilbert–Schmidt Cauchy, W²≤TΣG_ij. G is both positive semidefinite and entrywise nonnegative. Pair with L−f₀11ᵀ and discard the nonpositive summands.

PROVED in the spherical case. On the unit sphere in R^d take caps of radius θ+δ<π/2, normalized area F, and L_ij equal to their intersection area minus Δ, the maximum intersection for centres separated by ≥2θ. Centring yields f₀=F²−Δ, f₁=b=F−Δ. For fixed 0<θ<π/2 and small δ, Δ=O(δ^{d/2}). Near the bisector the difference direction has width O(δ), the other d−2 directions width O(√δ). For d>2 this beats the linear increase in F and strictly improves the reciprocal uninflated cap area for exact conflicts.

## Limits

No dimension dependence in the matrix estimate, but geometric constants depend on d and θ. One needs a bound for summed overlap. In d=2 the stated order comparison gives no improvement. No audit of the Gaussian converse outside this step.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No immediate application. For mutually orthogonal trace sectors W≤T already, and for many nearby probes the sum of overlap errors may grow quadratically.
- Spherical code bounds, ARGUED. In the classical case take all τ_i=ρ of trace one and E empty for a separated code. The test becomes a bound on cardinality. Compare its kernel ratio with known linear programming bounds first.
