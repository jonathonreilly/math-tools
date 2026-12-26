---
name: Coercivity from signed collision cycles
does: Bound motion after subtracting just the conserved signed means using the largest impact speed.
use_when: Reflections change signs and a small velocity difference is observed only at each interaction time.
kind: rigidity
field: Billiards
status: proved
checked: CHECKED by Codex by separating bridge and inconsistent-cycle updates
source: https://mathpreprints.org/QVVQK.VCQJS/ v1 §5.1 Lemma 5.1 and Theorem 5.2 pp. 21–22
found: 2026-12-26
---

## Statement

**PROVED.** In unfolded rectangular billiards take an isolated cluster \(C\) of positive masses with finitely many regular binary collisions on a time interval, connected collision multigraph, and diagonal sign transports \(D_e\) at impacts \(e=ij\). Velocities are constant between impacts. Collisions conserve kinetic energy and \(m_i\Delta v_i+m_jD_e\Delta v_j=0\). Suppose \(\|v_i^--D_ev_j^-\|\le a\) throughout the list. In each coordinate admitting vertex signs \(\tau_i\tau_j=(D_e)_{ss}\) on every edge, replace velocities by \(\tau_i v_i^s\) minus their mass mean. In the remaining coordinates \(U\) keep raw velocities. Every resulting vector has norm at most \(K_{|C|+|U|}a\) throughout, where \(K_1=0,\ K_d=\mu(3K_{d-1}+1)\) and \(\mu=\sqrt{\sum_C m_i/\min_C m_i}\).

## Why it works

**CHECKED.** Signed means are conserved, hence so is the remaining sum of mass-weighted squares. Stop just before the first edge attaining both final connectivity and final imbalance. A bridge joins two lower-rank clusters. Align their signs wherever possible. The difference of their means costs two endpoint deviations and the impact error. If just one side already lacks a mean in a coordinate, use its endpoint directly instead. Adding the tested particle's deviation gives \(3K_{d-1}+1\) by the vector triangle inequality. For a new negative cycle on a connected prefix, the edge measures the **sum** of signed velocities on newly inconsistent coordinates. Half this sum minus half the two deviations recovers the lost mean. Conservation extends the bound in both time directions at cost \(\mu\).

## Limits

The cost grows exponentially in the rank. An isolated vertex has no inconsistent loop in this model. I did not check the singular-orbit analysis or local ergodicity inputs.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed directly.** A nontrivial SU(2) transport can approach identity, so the inverse of the sign gap two has no uniform analogue. Even discrete signs lose exponentially in the number of sites.
