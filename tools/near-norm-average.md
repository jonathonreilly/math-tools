---
name: Averaging after covering near-norm directions
does: Reduce a finite-rank approximation norm while retaining its prescribed subspace error.
use_when: One can enlarge the interpolation space at a high rank cost but cannot tolerate large operator norms.
kind: bound
field: Banach space theory
status: proved
checked: Codex checked the net cardinality and both norm regimes
source: https://hexagonmath.org/2612.05889v2 §4.2, approximation under slow Euclidean growth
found: 2026-12-22
---

## Statement

PROVED step. Let real or complex $X$ have midpoint norm at most $1-\eta$ on unit-ball pairs separated by $\ge1/2$, with $\eta>0$. Fix $0<\delta<\min(1/8,\eta/2)$, $a=\lceil(1+4/\delta)^2\rceil$, $\beta=\max(7/8,1-\delta/2)$. Suppose $T\ne0$ has rank $r$, norm at most $L\ge8$ and $\|(T-I)|_E\|\le\theta\le1/2$. There is an enlargement $E'$ by at most $a^r$ dimensions such that for every $S$ approximating identity on $E'$ to the same tolerance and $\|S\|\le L$, $U=(T+S)/2$ has norm at most $\beta L$ and error at most $\theta$ on $E$. Its rank is at most $r+\mathrm{rank}(S)$. Common invariant subspaces stay invariant.

## Why it works

CHECKED. Cover the unit ball of the normalized range by a $\delta/2$-net of size at most $(1+4/\delta)^{2r}$ by packing. Within a cell, inputs in the unit ball with $\|Tx\|\ge(1-\delta)\|T\|$ have midpoint norm at least $1-3\delta/2$. Their distances are below $1/2$. Add one representative of each occupied cell to $E$. On such inputs $\|Sx\|\le2+L/2$, whence $\|Ux\|\le1+3L/4\le7L/8$. Elsewhere use the original $\delta$ slack.

## Limits

Existence of $S$ remains an input. Iteration can grow ranks by a tower of exponentials. I did not audit the paper's distortion-to-rank transfer.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct trace bound. Even uniformly small operator norm may leave arbitrarily many excited states. A rank budget independent of the cutoff would be needed for a finite-dimensional transfer application.
