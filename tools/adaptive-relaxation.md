---
name: Selecting relaxed constraints by a fixed point
does: Remove every large local defect with arbitrarily small loss of the constrained minimum.
use_when: Deleting constraints locally cures a defect but can move it elsewhere.
kind: local-to-global
field: Conformal geometry and variational analysis
status: proved
checked: Codex checked the abstract fixed point and energy squeeze by hand.
source: https://hexagonmath.org/2612.07524v1 §§6–7, Proposition 7.1 and Remarks 7.2–7.3, pp. 12–15
found: 2026-12-27
---

## Statement

**PROVED** for two-chart Dirichlet energy. **CHECKED** Abstract version. Fix ε > 0, minimum m, compact metric K. For every n cover K by finitely many compact cells C_i. For t in their unit cube let x_n(t) be a continuous family of relaxed minimizers in a metric space, with energies m_n(t) ≤ m. Write B_i for the closed set of t having a defect ≥ ε somewhere in C_i. Require t_i = 1 to rule out membership in B_i. Assume the following recovery property for any sequence of parameters. If for each active coordinate t_i > 0 there exists s in B_i with dist(x_n(t),x_n(s)) < 1/n, then liminf m_n(t) ≥ m. For every η > 0 some relaxation has no defect ≥ ε and energy > m−η.

## Why it works

**CHECKED** Take the continuous map whose i-th coordinate is max(0,1−2n dist(x_n(t),x_n(B_i))), set to zero for empty B_i. A Brouwer fixed point cannot lie in any B_i, since that coordinate would be one. Every positive coordinate certifies a nearby bad solution. Recovery now forces convergence of the minima.

**PROVED** In the paper the cells divide an arc into n pieces. Relax on intervals of radius t_i/n around their midpoints when t_i > 0. Full radius makes the minimizer harmonic across that cell, killing the diameter of the convex subdifferential. For any compactness limit H, all accumulation points of deleted intervals map to subdifferentials of diameter ≥ ε for one limiting potential. This image has finite length. Slicing recovers admissibility, so weak lower semicontinuity gives the required lower bound.

## Limits

**ARGUED** Recovery must be proved for the limit of the chosen solutions. Small individual intervals give no bound on their union. Remark 7.3 destroys recovery by requiring constancy on each remaining interval. I did not independently verify compactness of the potentials, the limiting iteration or the global welding argument.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested for variational bounds on a cut. First remove constraints around a dense family of bad boundary data. If a positive fraction of the pressure cost can disappear in the limit, recovery fails. There is no Wilson recovery estimate here.
