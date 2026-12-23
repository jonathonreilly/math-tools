---
name: Fresh-edge accounting for two arms inside a restriction
does: Control distinct clusters reaching a boundary even when they reconnect outside.
use_when: A coloring leaves independent edge coins and detects multiple clusters with positive probability.
kind: bound
field: Percolation
status: proved
checked: Scan author checked the single-square parity obstruction
source: Hexagon 2612.04749v1 [Yan Ru Pei, Theorem 1.6, Lemma 3.1 and §4](https://hexagonmath.org/pdf/2612.04749v1#page=10) [2026-12-20 L318–329](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L318-L329)
found: 2026-12-20
---

## Statement

In infinite-volume free FK–Ising on $\mathbb Z^d$, $d\ge2,\beta>0,p=1-e^{-2\beta}$, the probability that neighboring vertices lie in distinct clusters both reaching the boundary inside the radius-$m$ box is at most $C(d,p)\sqrt{\log m/m}$ for $m\ge2$.

## Why it works

Given colors, equal-color edges are fresh coins. For closed coin edges $H$ between distinct boundary clusters, $pE|H|=E\sum_C(pk_C-o_C)$ where $k_C,o_C$ count incident coins and open ones. Test reachability without the current edge. Explore by fresh coins, bound deviations at all stopping lengths by order $\sqrt{k_C\log m}$ outside a small tail, then use surface size and Cauchy–Schwarz. The two arms share color with probability at least half even if joined outside.

## Limits

Needs the fresh conditional coin representation and detection probability.

## Tried on

- Yang–Mills mass gap (2026-12-20): Failed for ordinary cluster colors on lifted SU(2) signs. On one plaquette all pair correlations vanish while the fourfold mean is $\tanh t$. Independent fair component colors would force independence.
