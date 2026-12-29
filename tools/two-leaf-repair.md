---
name: Deleting two leaves from a disconnected realization
does: Decide potential disconnection of a degree partition with two ones by a single graphicality test.
use_when: A deletion may create a loop or duplicate edge when neighbor degrees are restored.
kind: counting
field: Graph realization
status: proved
checked: CHECKED all neighbor cases by hand.
source: https://doi.org/10.5281/zenodo.25651510 p. 1, Lemma 2 and Theorem 1
found: 2026-12-26
---

## Statement

PROVED. A positive graphical partition of \(2n,\ n\ge2\), with at least two ones admits a disconnected simple realization iff deleting two ones leaves a graphical partition. Consequently the number of such potentially disconnected partitions with at least two ones is the number of graphical partitions of \(2n-2\).

## Why it works

CHECKED. Add an isolated edge for sufficiency. In the reverse direction delete two leaves. If adjacent, stop. If their distinct neighbors are nonadjacent join them. Otherwise the leaves lie in the same component. Borrow an edge \(xy\) from another component, delete it and add \(ax,by\) to the former neighbors \(a,b\). Both edges are fresh and distinct even if \(a=b\). This repairs all degrees without requiring that the repaired graph stay disconnected.

## Limits

No isolated vertices. With only one original edge the added-edge argument has no other component. Partitions with zero or one leaf still require separate analysis. The computational tables were not checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Rerouting a plaquette boundary through another component need not preserve locality or weight.
