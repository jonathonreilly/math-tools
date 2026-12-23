---
name: Matched moving norms along a product
does: Keep large norm conversions confined to the two ends of a long product.
use_when: Each time segment admits a better estimate in a different metric.
kind: multiscale
field: Analysis
status: proved
checked: Scan author checked endpoint cancellation on the identity channel
source: 2612.32945 [Li, Ke, Qiu and Zhang, §3.2 and Proposition 6.1](https://arxiv.org/pdf/2612.32945#page=7) [2026-12-22 L323–334](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L323-L334)
found: 2026-12-22
---

## Statement

For bounded maps $T_i:H_i\to H_{i+1}$ and bounded invertible $W_i$ on each space, if $\log\|W_{i+1}T_iW_i^{-1}\|\le-\gamma+e_i$, then $\|T_{k-1}\cdots T_0\|\le\|W_k^{-1}\|\|W_0\|\exp(-k\gamma+\sum e_i)$.

## Why it works

Use exactly the same metric at each shared endpoint. The Kuramoto–Sivashinsky application chooses a weight from the gap above a convex envelope. Its material derivative supplies a favorable velocity variance, leaving the speed-cap conversion on unfinished pieces.

## Limits

A fresh weight per side requires paying intermediate mismatches. For $T_i=I,W_i=e^{-i}I$ the last endpoint cancels all apparent contraction.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Test the two propagated guard readings in a common separator metric. The endpoint cost plus errors must lie below $\gamma k$ by a growing margin.
