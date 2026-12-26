---
name: Forcing projection limits by repeated variance reduction
does: Force the strong limit of positive contractions to be a projection using repeated Gram estimates.
use_when: Averages of nearly independent projection images represent points that must remain sharp in a compactification.
kind: rigidity
field: Operator theory
status: proved
checked: Codex checked the Gram sum, variance recursion and strong convergence requirement
source: https://hexagonmath.org/2612.08024v1 §4.1 Birth step and §6.1 proof that the limiting operators are projections
found: 2026-12-26
---

## Statement

**PROVED** (variance argument). Let \(0\le A_n\le I\) on a Hilbert space with \(A_n\to A\) strongly. For each unit \(x\) in a dense subset of the unit sphere set \(v_n=\langle A_nx,x\rangle-\|A_nx\|^2\). Suppose on a tail \(v_{n+1}\le v_n+3e_n,\ e_n\ge0,\ \sum e_n<\infty\). At designated steps write \(A_{n+1}x=\sum_i t_i x_i\) with finite probability weights. Require
\[
 \langle A_{n+1}x,x\rangle\le\langle A_nx,x\rangle+e_n,\quad
 \|x_i\|^2\ge\langle A_nx,x\rangle-4e_n,\quad
 \Re\langle x_i,x_j\rangle\ge\|A_nx\|^2-4e_n\quad(i\ne j).
\]
If \(\prod(1-\sum_i t_i^2)=0\) over every tail of designated steps, then \(A\) is an orthogonal projection.

## Why it works

**CHECKED** The diagonal mass \(\lambda=\sum_i t_i^2\) gives \(v_{n+1}\le(1-\lambda)v_n+5e_n\). Iterate from any late step, send the terminal index to infinity, then send the start to infinity. Strong convergence gives \(\langle(A-A^2)x,x\rangle=0\). Use continuity and positivity.

**PROVED** The paper embeds \(x\) in two end copies as \((x,x)/\sqrt2\) with intervening zeros. Reversing selected blocks permits independent choices of the two parent subspaces. If a new block constrains its ends to those subspaces and approximates every allowed end pair within \(\beta(\|g\|+\|g'\|)\), its compressed projection differs from the mean of the two parent projections by at most \(2\beta\). Iteration realizes dyadic mixtures.

## Limits

Weak convergence alone loses squared norms. The paper obtains strong convergence separately. I did not audit its complete finite-model construction, prescribed spectrum or exclusion of all additional invariant subspaces.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). Test a normalized transfer operator on the vacuum complement. A limit projection can be nonzero there and strong convergence misses escaping modes. Insufficient for trace purity.
- **ARGUED** Invariant subspace problem. Prescribing only the two endpoint subspaces would require the full exclusion argument. This variance step does not supply it.
