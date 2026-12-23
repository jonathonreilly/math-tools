---
name: Multi-terminal wiring cost at a separator
does: Bound through-connections by two-sided pair probabilities at the sharp price of wiring.
use_when: Many terminals may be reached simultaneously in a cluster model.
kind: bound
field: Percolation
status: proved
checked: none
source: Hexagon 2612.05140v1 [Ian D’Ambrosio, Theorem 1 and Lemmas 2–3](https://hexagonmath.org/pdf/2612.05140v1#page=5) [2026-12-21 L303–316](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L303-L316)
found: 2026-12-21
---

## Statement

In a finite random-cluster graph with nonnegative edge weights and component factor $q\ge2$, let $W$ separate $x,y$, $|W|=k\ge1$. With connection probabilities $\tau$, $\tau(x,y)\le C_q(k)\sum_{w\in W}\tau(x,w)\tau(w,y)$ where the best universal constant is $q^{k-1}/k$ for $q>2$ and one for $q=2$.

## Why it works

Explore from $x$ and wire reached terminals $U$. The tilt is $q^{|U|-b_U}$ for $b_U$ components meeting them. Exposing the free cluster of $y$ hitting $j$ terminals costs $q^{j-1}$. Monotonicity controls the remaining normalizer. For $q>2$ pay the maximum per hit at $j=k$. The Ising endpoint uses its own inequality.

## Limits

Rare simultaneous activation on both sides costs $q^{k-1}$ and approaches the sharp ratio for $q>2$. The jump at two is real for $k\ge3$.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. Count jointly forced labels before a slab recursion. Sparse one-point crossings alone are insufficient. SU(2) does not imply random-cluster parameter two.
