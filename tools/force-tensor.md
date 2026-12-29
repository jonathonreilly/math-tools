---
name: Projected forces and traceless distance tensors
does: Reduce a many-body stationary energy bound to one-edge inequalities and a quadratic certificate.
use_when: Forces and squared distances are linked nonlinearly but stationarity gives bilinear identities.
kind: computation-to-proof
field: Geometric optimization
status: proved
checked: CHECKED by Codex by rederiving the distance polarization and the signed sum of lower bounds.
source: https://doi.org/10.5281/zenodo.25652619 §5.1–5.3, equations (5.1)–(5.4), pp. 12–13
found: 2026-12-26
---

## Statement

**PROVED** in dimension three. **CHECKED** general certificate. For distinct $x_i\in\mathbb R^d$ stationary for $\sum_{i<j} V(\|x_i-x_j\|)$, $V$ differentiable, let $q_e=\|x_i-x_j\|^2$, $\gamma_e=V'(\sqrt{q_e})/\sqrt{q_e}$, $z=(1,q,\gamma)$. Set $q_{ii}=0$. Form $F$ as any linear combination of
$\sum_{j\ne i}\gamma_{ij}(q_{ij}+q_{ik}-q_{jk})$.
Let $B$ be any sum of nonnegatively weighted squares
\[
\left\|\sum_e b_e(u_eu_e^T-q_e I/d)\right\|_F^2,\quad u_{ij}=x_i-x_j .
\]
If $c+\sum_e m_e(q_e,\gamma_e)+F-B\ge-\eta$ on a containing box, with quadratic $m_e$, and $V(\sqrt{q_e})-m_e(q_e,\gamma_e)\ge l_e$ on each allowed edge arc, then $E\ge\sum_e l_e-c-\eta$. One may add $\alpha\cdot q$ to the left of the edge inequalities if $\alpha\cdot q\le0$ on configurations.

## Why it works

**CHECKED.** Dot the force at $i$ with $2(x_i-x_k)$ to kill $F$. Tensor inner products equal $(u_e\cdot u_f)^2-q_eq_f/d$, with $2u_{ij}\cdot u_{kl}=q_{il}+q_{jk}-q_{ik}-q_{jl}$. Thus $B$ is a quadratic polynomial in distances but only needs to be positive on realizable data. Subtract it before doing the Gram test. Sum the edge bounds and use $\sum m_e\ge-c-\eta+B$. A zero-sum vector $b$ gives $\sum_{i<j} b_i b_jq_{ij}=-\|\sum b_i x_i\|^2$.

## Limits

The test is for stationary configurations. Interval arcs must cover the candidate sublevel and include both radial branches unless separation has been proved. No certificate tree was replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. For an integrated Wilson observable replace stationarity by Haar integration by parts, retaining the divergence of the multiplier. Test a single link first. A divergence cost proportional to the number of links without cancellation defeats the transfer.
