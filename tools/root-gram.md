---
name: Bounding a singular Gram correction from touching rows
does: Bound a bordered determinant by projecting against only rows that touch the test columns.
use_when: The residual nullspace has dimension one less than the number of tests and a rank one term completes it.
kind: bound
field: Additive combinatorics
status: proved
checked: Codex checked the determinant expansion, order direction and two-dimensional sign test by hand.
source: https://hexagonmath.org/2612.07535v1 §5, equation (1), p. 7 and §14, Proposition 6
found: 2026-12-27
---

## Statement

**PROVED** in three tests. **CHECKED** Let U have independent real rows and nullity k−1, k≥2. Let T have k columns in the ambient space. Write K=UUᵀ, H=TᵀT, V=UT, P=H−VᵀK⁻¹V. Form P₀ analogously with any subset of rows, e.g. those with V-row nonzero. For z∈ℝ^k and α>0,
\[
 \det\begin{pmatrix}K&V\\ V^T&H+αzz^T\end{pmatrix}
 =α\det K\ z^T\operatorname{adj}(P)z
 \le α\det K\ z^T\operatorname{adj}(P_0)z .
\]

## Why it works

**CHECKED** P is the Gram matrix of the tests projected onto ker U, so det P=0 and 0≤P≤P₀. Eliminate K and expand the determinant in the last rank-one addition. For nonzero z the adjugate contraction equals ‖z‖² times the determinant of the compression to z⊥. Ordered eigenvalues give monotonicity even when singular. If a component has just one touching row with test vector w, its subtraction is (K_component⁻¹)_{ii} wwᵀ. Restricting to an adjacent pair of squared norms three and inner product ±1 improves the diagonal lower bound from 1/3 to 3/8.

**PROVED** The paper also uses a sign test. In dimension two, two projections perpendicular to a third nonzero projection and having positive evaluations on the same kernel vector must have positive mutual inner product. An inverse Gram sign can contradict this.

## Limits

**ARGUED** Retain the full determinant cost det K. Dropping rows in that factor is unjustified. The classification needs cited path bounds and finite searches that I did not check.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A cut with a growing number of surviving directions lacks the fixed rank defect used here.
