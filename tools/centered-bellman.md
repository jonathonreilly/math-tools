---
name: Statewise recentering of a convex Bellman lift
does: Represents robust discounted soft control by a convex program whose state scales can be updated exactly.
use_when: A common exponential shift leaves an unmanageable spread of state values.
kind: construction
field: Robust optimization
status: proved
checked: Codex checked the dummy coordinate, uniqueness and residual rescaling
source: https://arxiv.org/pdf/2612.36835v1 §3, (11)–(16), Theorem 1, Lemma 3 and Proposition 4(i), pp. 7–9, 15
found: 2026-12-28
---

## Statement

PROVED. For finite nonempty states and actions, real rewards \(r_{sa}\), \(0\le\gamma<1,\alpha>0\), full-support reference probabilities \(\nu_{sa}\) per state and independently chosen nonempty compact transition sets \(U_{sa}\) in the state simplex, define
\(Q_{sa}=r_{sa}+\gamma\min_{p\in U_{sa}}p\cdot V,\ V_s=\alpha\log\sum_a\nu_{sa}e^{Q_{sa}/\alpha}\).
For any state center \(C\) and \(c_s>0\), maximize \(c\cdot y\) over positive \(y,q\) satisfying
\[
 y_s=\sum_a\nu_{sa}q_{sa},\qquad
 q_{sa}\le\min_{p\in U_{sa}}\exp((r_{sa}-C_s+\gamma p\cdot C)/\alpha)\prod_j y_j^{\gamma p_j}.
\]
This convex program has unique optimum \(y_s=e^{(V_s-C_s)/\alpha},q_{sa}=e^{(Q_{sa}-C_s)/\alpha}\). Replacing \(C\) by \(C+\Delta\) multiplies both arrays and both residuals in row \(s\) by \(e^{-\Delta_s/\alpha}\) for the same represented values.

## Why it works

CHECKED. Add a constant coordinate 1 of weight \(1-\gamma\) to obtain concave geometric means. Infima preserve hypographs by intersection. Logs give a Bellman subsolution. Monotone contraction bounds it by the fixed point. Equality of the objective forces equality of \(y\), then of every \(q\) by full support. The \(p\cdot\Delta\) terms cancel exactly. If the old center error is bounded by \(E\) and a proposed value has certified error \(\le aE\) for \(0<a<1\), damping by \(0<\theta\le1\) gives the new bound \([1-\theta(1-a)]E\).

## Limits

Exact recentering preserves feasible points and the optimizer, not arbitrary objective values or dual stationarity. The geometric-mean lift builds on earlier work (CITED). I did not check oracle complexity or convergence of the sampled algorithm.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. Subtracting a known extensive term from log weights helps conditioning, but the transfer eigenproblem has no supplied discount below one. Imposing one assumes the contraction sought.
