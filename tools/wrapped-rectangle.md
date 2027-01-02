---
name: Winding parities and a lower bound on the box defect
does: Forces failure at an explicit coupling for each fixed Wilson size.
use_when: A flat-connection limit is available without a quantitative onset scale.
kind: bound
field: Lattice gauge theory
status: proved
checked: Codex checked the charged transfer including coincident sites and derived the simultaneous parity estimate.
source: https://zenodo.org/records/25678277/files/02_Technical_Reference.pdf p. 14, https://doi.org/10.5281/zenodo.25552037 Lemmas 1–3, https://doi.org/10.5281/zenodo.25549767 Lemmas 1–2, coverage/su2-lattice-2026-12-notes.md §4
found: 2027-01-01
---

## Statement

CHECKED synthesis. Use SU(2) Wilson density with exponent $\beta\sum\operatorname{tr}(U_p)/2$ on periodic boxes with three spatial periods $2s$, $s\ge4$ integer. Denote the partition function at time period $t$ by $Z_t$, and $p_s=2\log Z_s-\log Z_{2s}$. Then
\[
 4(e^{p_s}-1)\ge 3-36s^2/\beta \quad(\beta\ge3/2).
\]
In particular $p_s>\log(7/6)$ whenever $\beta\ge16s^2$.

## Why it works

On the larger cube let $P_i(t)$ be the ordinary trace winding once in spatial direction $i$ on slice $t$. Its squared mean in the sense $E[P_i^2]$ is at least one, since the remaining adjoint character has nonnegative expectation by taking $i$ as time with one auxiliary adjoint charge.

The mean normalized rectangle $w(n,m)$ is log convex in either length up to the full period. Orient time along $n$ with period $D$. Multiplication by the spatial path divided by $\sqrt2$ is an isometry $J$ into the matrix-valued slice. Transfer $T_c$ with the fundamental and dual charges at its ends is positive by the simultaneous gauge projection, even when both ends coincide. Expanding $\operatorname{Tr}(T^{D-n}J^*T_c^nJ)$ in both eigenbases gives a positive mixture of products of powers. Use the identity at power zero and Cauchy. Divide by $Z_D$ and exchange axes. Thus $w(s,2s)\ge w(1,1)^{2s^2}$. The one-face mean is at least $1-3/(2\beta)$ by [plaquette-moments-b26](plaquette-moments-b26-su2-lattice-2026-12.md). Comparing the two windings after time transport gives $E(P_i(0)-P_i(s))^2\le8(1-w(s,2s))$, hence their correlation is at least $1-12s^2/\beta$.

Diagonalize transfer and spatial center flips jointly. Each $P_i$ changes just its own parity. Each off-diagonal pair contributes squared matrix element at most four to the sum over directions and diagonal pairs contribute zero. With $w_a=\lambda_a^s/Z_s$ the upper bound on the sum of correlations is $4(1-\sum w_a^2)/\sum w_a^2$.

## Limits

This excludes small boxes at high $\beta$. It supplies no lower bound on the coupling of first failure. U(1) has a parallel estimate, with complex windings and conjugate correlations.

## Tried on

- High-coupling widths (2027-01-01), CHECKED. A box ending a passage at $\beta=b$ has $s>\sqrt b/4$, so both periods in its log ratio satisfy the minimum-length condition of 25553273 eventually. This avoids assuming the relative scaling of size and coupling.
