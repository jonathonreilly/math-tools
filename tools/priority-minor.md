---
name: Random priority minors for sparse incidence matrices
does: Lower-bounds rank over every field using the degrees around each column.
use_when: Distinct columns meet in at most one row and a characteristic-free rank bound is needed.
kind: bound
field: Simplicial torsion
status: proved
checked: Codex checked conditional independence, triangularity and the failure for a four-cycle
source: https://hexagonmath.org/2612.08097v1 §3, pivot rank lemma and proof
found: 2026-12-26
---

## Statement

**PROVED.** Let $B$ be a finite matrix over any field. Ignore zero rows and write $t_i$ for row weights and $I_j$ for column supports. If $|I_j\cap I_k|\le1$ for distinct columns, then
$$
\operatorname{rank} B\ \ge\ \sum_j\int_0^1\left[1-\prod_{i\in I_j}(1-x^{t_i-1})\right]\,dx .
$$
For $|I_j|\le s$, $s\ge2$, this is at least $\sum_i (t_i/s)\int_0^1[1-(1-x^{t_i-1})^s]\,dx$.

## Why it works

**CHECKED.** Give columns independent continuous uniform priorities. A winner in any row keeps one such row. These witnesses are distinct. Increasing priority order in both lists makes the selected minor lower triangular. Conditional on priority $x$ for $j$, its competitions involve disjoint sets of other columns, giving the product. Pad failures with ones to length $s$ and bound their product by the mean of their $s$th powers. A singleton row contributes a certain win.

## Limits

**CHECKED.** The all-ones two-by-two matrix would yield $4/3$ for rank one, because both competitions are identical. No control of the smallest singular value follows. The induction improving the constants and the extremal torsion asymptotics were not checked.

## Tried on

- **Yang–Mills (2026-12-26), limited use only.** Edge versus plaquette incidence on a sufficiently large periodic four-cube satisfies the overlap test. It can count independent linear constraints. Rescaling the matrix to zero preserves the count and destroys coercivity, killing a rank-only route to the gap.
