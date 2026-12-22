---
name: Cycle gluing with a terminal pairing state
does: Determine if two path covers glue to one cycle without retaining their interiors.
use_when: The same boundary endpoints can support several incompatible connection patterns.
kind: construction
field: Graph theory
status: proved
checked: Report did not verify the computer classifications
source: [MathRSI, pp. 1–2](https://github.com/lisresearchgroup/math-rsi/blob/3da6afae4dae68728c6274a3561ae4a0385e52a8/papers/ruskey-savage-q6-q7-20261220.pdf) pp. 1–2 [2026-12-22 L522](../reports/arxiv-scan-2026-12-22-astra63.md#L522)
found: 2026-12-22
---

## Statement

Split a finite graph into two sides and prescribe disjoint cross edges. Assume each side is covered by disjoint paths, no internal cycles, whose endpoints are exactly the incident cross-edge terminals. Identify the terminal lists by the cross edges. Each path cover defines a perfect matching on that common list. The glued spanning graph is a Hamiltonian cycle iff the union of those two matchings as a multigraph is connected.

## Why it works

Contract every path to one edge and identify the crossing pairs. The resulting two-regular multigraph has the same component count. In the hypercube search first choose a split balancing uncovered parity counts, then remember the complete matching, including nonadjacent pairs.

## Limits

Counts lose connectivity. On four terminals two identical matchings give two components while different matchings give one. The lemma does not certify the reported exhaustive $Q_6,Q_7$ extension results.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Before compressing a separator to counts, compare equal terminal sets with different pairings and test whether the desired observable distinguishes them.
