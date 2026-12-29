---
name: Tensorizing the quarter-volume edge profile
does: Prove a uniform cut threshold on unequal Cartesian grids by paying the concavity defect with crossing edges.
use_when: A layer estimate loses a Jensen gap and the fullest and emptiest layers must be connected.
kind: bound
field: Graph isoperimetry
status: proved
checked: Codex checked both chord cases, normalization and the balanced split by hand.
source: https://hexagonmath.org/2612.07542v1 §2, Lemmas 2 and 3, pp. 2–3
found: 2026-12-27
---

## Statement

**PROVED** For a Cartesian product of finite paths with positive side sizes ≤ L and N vertices, every vertex set S has edge boundary satisfying L|∂S| ≥ min(4|S|,N,4(N−|S|)). When L is the largest size and nonnegative integer budgets c_v total < N/L, there is an empty vertex q from which more than 3N/4 vertices burn, starting with q and adding vertices with more burned neighbours than their budget.

## Why it works

**CHECKED** Write φ(a)=min(4a,1,4−4a). Induct on dimension, keeping L fixed. For m layers of densities a_i, extremes p,M, the normalized internal boundary pays the average of φ(a_i), and the crossing lines pay at least (L/m)(M−p). The concave profile exceeds its chord on [p,M] by at most M−p. It suffices by symmetry to check the kink 1/4 when present. Write x=1/4−p and y=M−1/4. The defect times x+y is 4xy for y≤1/2. Otherwise it is 8xy−2x=(x+y)²−(y−3x)²−2x(1−4x). Both are ≤(x+y)².

Fix a longest side. If the rest are singleton sides there is no budget. Otherwise bisect another nonsingleton side as evenly as possible. One piece of size N′≥N/3 is under budget N′/L. By induction burn >3N′/4≥N/4 there. These vertices also burn in the full graph. The final boundary is bounded by the total outside budget, so the profile forces >3N/4.

## Limits

**ARGUED** The strict threshold is necessary for the cut dichotomy, as a central layer cut shows. The paper credits earlier grid inequalities and the hypercube burn. I checked the direct unequal-side proof, without replaying the Mathlib development.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no independent gap estimate. In four dimensions the geometric threshold scales as D³. An action cost per boundary edge uniform under refinement would need a new input, and the counting argument is identical for U(1).
