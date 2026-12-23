---
name: Anisotropic collision coercivity modulo conserved directions
does: Bound a pairwise transverse dissipation below by weighted distance from affine velocities.
use_when: The quadratic form cannot see translations or a common dilation.
kind: bound
field: Kinetic theory
status: proved
checked: none
source: [arXiv 2612.05077](https://arxiv.org/abs/2612.05077) Def 5.7 and Prop 5.8, [2026-12-04 L23–25](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-04-luna.md#L23-L25)
found: 2026-12-04
---

## Statement

For distinct $v_i\in\mathbb R^3$, arbitrary $p_i\in\mathbb R^3$, put $w_i=(1+|v_i|^2)^{-3/2}$, $u_i=v_i-\sum w_jv_j/\sum w_j$ and $Q=N^{-1}\sum w_i u_i u_i^T$. With $\kappa=\mathrm{tr}Q-\lambda_{\max}Q$, one has $N^{-1}\sum_{i<j}|(v_i-v_j)\times(p_i-p_j)|^2/|v_i-v_j|^3\ge\kappa\min_{a\in\mathbb R^3,b\in\mathbb R}\sum_i w_i|p_i-a-bv_i|^2$.

## Why it works

Remove the minimizing affine part before expanding. Replace the denominator factor by $w_iw_j$ from below. Centering and trace orthogonality remove bad cross terms, leaving the matrix $\mathrm{tr}(Q)I-Q$ and nonnegative squares.

## Limits

Collinear configurations give zero. Fisher estimates still need control of the bad empirical moment set.

## Tried on

- Yang–Mills mass gap (2026-12-04): Untested. Identify the exact null directions of a gauge dissipation first. Kinetic conservation laws do not give Wilson coercivity.
