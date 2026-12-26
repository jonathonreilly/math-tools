---
name: Fourth trace from disjoint codegrees
does: Reduce control of a fourth spectral moment to a weighted matching of disjoint endpoint pairs.
use_when: One can estimate simultaneous common-neighbor counts only for disjoint pairs.
kind: bound
field: Extremal combinatorics
status: proved
checked: Substochastic completion and the conflict bound (Codex, by hand)
source: https://hexagonmath.org/2612.08276v1 §2 Theorem 2.4 pp. 8–9, application §8.3
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be the adjacency matrix of a simple $H$-regular graph on $N$ vertices, $H\ge1$, and $c_{xy}=(A^2)_{xy}$. For a matching $M$ of arbitrary distinct vertex pairs, not necessarily edges,
$$\operatorname{tr} A^4\le NH^2+3H^2\max_M\sum_{\{x,y\}\in M}c_{xy}.$$
CHECKED. More generally for a symmetric nonnegative zero-diagonal matrix $C$ with row sums $\le R$, $\sum_{xy}C_{xy}^2\le3R\max_M\sum_M C_{xy}$.

## Why it works

For $R>0$ complete $Q=C/R$ to a doubly stochastic matrix with diagonal blocks $Q,Q^\top$ and off-diagonal blocks the diagonal row and column deficits. CITED Birkhoff decomposition yields a mixture of partial permutations upstairs on the original vertices. Every directed pair in one partial permutation conflicts with at most two others at its endpoints, so three colors suffice, including for digons. Pair the mixture with $C$. For codegrees the omitted diagonal contributes $NH^2$ and the remaining row sum is $H(H-1)$, so even that smaller multiplier can replace $H^2$ off the diagonal.

## Limits

The maximizing matching depends on the graph. Controlling the mean for a fixed matching does not automatically bound its expected maximum. I have not checked the full random transfer in §8.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. For a finite coarse positive overlap matrix, first bound the off-diagonal row mass and worst disjoint sum in the trace normalization. If either grows with the number of cells so their product diverges, this bound cannot close. The diagonal must be handled separately.
