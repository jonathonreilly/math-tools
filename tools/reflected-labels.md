---
name: Matching error from reflected entropy
does: Controls the optimal relabelling error of a joint distribution by the entropy of the squared singular values of its entrywise square root.
use_when: Two observations may copy a hidden label up to an unknown permutation.
kind: bound
field: Markov chains and information theory
status: proved
checked: Codex checked the threshold graph and both normalization constants in nats.
source: https://hexagonmath.org/pdf/2612.07446v1#page=3, Lemma 3 and Theorem 1
found: 2026-12-25
---

## Statement

PROVED (Pei). Let $p$ be a $q\times q$ joint probability table, $q\ge2$, with marginals $x,y$ and $B_{ij}=\sqrt{p_{ij}}$. Let $\lambda$ be the vector of eigenvalues of $BB^*$, $\alpha=\min_i\min(x_i,y_i)$, $e=1-\max_\pi\sum_i p_{i,\pi(i)}$ over permutations. For entropy in nats with $0\log0=0$,
\[
 0\le\Delta=H(x)+H(y)-2H(\lambda),\qquad e\le2q^3\Delta,\qquad \Delta\le8e/\alpha
\]
where only the last bound requires $\alpha>0$.

## Why it works

PROVED. A two-row diagonalization bounds $\Delta$ below by $(BB^*)_{ij}^2/(x_i+x_j)$ for distinct rows of positive combined mass. An edge of maximum mass $M$ in a component above threshold $2q\Delta$ cannot have a neighbour of mass $v$ in that component. For a shared column the numerator is at least $Mv$ and the denominator at most $2qM$. Transpose for a shared row. The heavy edges form a matching. Conversely align the diagonal, delete the off-diagonal entries of $B$ at squared Frobenius cost $e$ and bound each Gram off-diagonal sum of squares by $4e$. Apply $\log z\le z-1$ weighted by the inverse marginal masses.

## Limits

CHECKED. A small table deficit identifies a permutation only on this table. A chain of overlapping pairs of independent bits copies one bit perfectly for just one step. Persistent labels require consistency and control of rare masses.

## Tried on

- Yang–Mills (2026-12-25) — ARGUED, open as a diagnostic for block labels. Test labels two scales apart and check a common Markov law before drawing tail conclusions. Even perfect phase recovery leaves gapless modes within each phase possible.
