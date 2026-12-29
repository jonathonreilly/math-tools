---
name: Eliminating extreme bridges by partial stationarity
does: Deduce vanishing double connections from a two-ended cluster with a pivotal edge.
use_when: The law has one translation symmetry and an infinite cluster with bottlenecks.
kind: decay-and-gaps
field: Random currents and percolation
status: proved
checked: CHECKED by Codex by ordering the separating edges and testing three escaping rays
source: https://hexagonmath.org/2612.07435v1 §3, bridge lemma and energy comparison
found: 2026-12-28
---

## Statement

PROVED in the current setting. CHECKED abstract form. On a countable locally finite graph take a random locally finite multigraph invariant under a countable symmetry group with infinite orbits on the underlying edges. Assume almost surely a unique infinite component $C$, at most two infinite components after any finite edge deletion in $C$, and a nonempty set $U$ of single edges separating $C$ into two infinite pieces. Then deleting all of $U$ leaves only finite components. For fixed $x$, the probability of two edge-disjoint paths to $y$ tends to zero as $y$ escapes finite sets. At most two edge-disjoint rays leave $x$.

## Why it works

An extreme edge has all other members of $U$ on one side. Three extremes would cut off three disjoint infinite pieces. Hence there are at most two, and invariance on infinite orbits forces none. A ray missing $U$ lies on an outer side of every pair of bridges since their middle piece is finite. The sides away from the ray nest strictly. A finite path from the ray past any chosen bridge crosses every earlier one, so there would be a first bridge, an extreme. Local finiteness now gives finiteness. Two paths cannot cross a single bridge disjointly. Three disjoint rays would use distinct bridges with disjoint infinite outer sides.

## Limits

No rate. The existence of the separating edge matters, even on a two-ended strip with cycles. In the application a hypothetical energy discrepancy produces bridges. Two far bridges isolate a finite component whose two exterior sources can be erased at cost bounded by a correlation of at most one. Switching then contradicts the double-connection limit in the hard case. I did not audit the full current construction or the ends theorem.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A positive current representation with these ends would still supply no exponential rate. A two-ended chain of long random blocks tests that loss immediately.
