---
name: Restoring likelihood order on moving supports
does: Relabel state-dependent observations so a Bellman update preserves monotone likelihood ratio order.
use_when: Rows move between disjoint observation labels although there are only a few ordered outcomes.
kind: comparison
field: Partially observed control
status: proved
checked: Reader checked the negative minor and finite-horizon update. Infinite-horizon convergence and optimization of the policy not checked.
source: https://arxiv.org/pdf/2612.40096v1 §III.B–C, Proposition 3 and Lemmas 1–2, Theorem 1
found: 2026-12-26
---

## Statement

PROVED, finite-horizon step. Let τ≥0 be an observed integer, β a belief on finitely many ordered modes, and a range over a fixed nonempty finite action set. First predict by a row-stochastic matrix P_a with nonnegative ordered 2×2 minors. In predicted mode i observe 0 with probability \(0<\lambda_i(a)<1\), nonincreasing in i, and τ+1 otherwise. The observation becomes the new τ. Order beliefs by \(\beta\le_r\beta'\) when \(\beta_i\beta'_j\ge\beta_j\beta'_i\) for i<j. For each action take an increasing real cost in (τ,β). With nonnegative discount, expectation of any increasing finite continuation value under this update is increasing, and minimization of cost plus that term preserves the order.

## Why it works

CHECKED. Even constant success probability λ gives determinant −λ(1−λ) on rows τ=0,2 and observed columns 0,1. Replace each row's two points by bits 0,1. The new emission minor is λ_i−λ_j≥0. Prediction preserves the order by expanding the two cross products in pairs i<j. Multiplying predicted weights by a fixed likelihood preserves order, and changing bit from 0 to 1 increases the posterior by the emission minor. The failure probability increases because likelihood order implies stochastic order. Couple the two bits by one uniform draw, then lift via (τ,bit)↦0 or τ+1, increasing in both arguments. Take expectations and minimize.

## Limits

The bit must be recoverable given the current observed state. If the probabilities depend on τ, extra monotonicity assumptions are needed. An increasing minimum alone gives no order on the optimizing actions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A radial SU(2) update would need an ordered residual label retaining the whole posterior, plus control of angular correlations. Monotonicity supplies no strict contraction.
