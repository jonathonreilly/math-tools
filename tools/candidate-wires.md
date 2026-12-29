---
name: Local matching diagrams from unused transition slots
does: Compile a two-way deterministic automaton into symbolwise perfect matchings of quadratic degree.
use_when: Successor data live at one endpoint while the other endpoint must route a tour without reading its neighbor.
kind: construction
field: Automata theory
status: proved
checked: CHECKED by Codex — the sink count, leaf completion and port count by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-exponential-two-way-deterministic-state-lower-bound-for-one-way-liveness-September-25-2026/main.pdf §1 and §4
found: 2026-12-27
---

## Statement

PROVED. An $s$-state deterministic, possibly partial, single-head automaton starts on the left marker of a finite read-only word. Transitions use only state and scanned symbol, move by $0,\pm1$ and stay within the two markers. Acceptance means ever visiting a final state. Replace each symbol, including markers, by a fixed perfect matching of two banks of $4(s+1)^2$ ports each. Glue consecutive banks by index and discard closed components. Acceptance is equivalent to some path from a left outer port in $\{1,2\}$ to a right outer port in $\{1,2\}$. For success only after a positive number of steps use $4(s+2)^2$ ports per bank.

## Why it works

PROVED. Redirect acceptance into a sweeping state ending at a unique designated right sink. In the undirected multigraph of successors its component is exactly its basin and is a tree. Across a boundary allocate one edge per direction and pair of states. Always attach its target. At the source attach to the actual state if enabled and otherwise to a private leaf. Add two test leaves at the start and sink. Double each edge into opposite lanes. At each vertex join arrivals to departures by the next incidence in a cyclic order. Leave the joins at test leaves cut and pair all surplus exterior ports locally. Contract each cell into its port pairing.

CHECKED. With $N=s+1$ this uses $2N^2$ slots times two lanes. Each non-sink basin vertex contributes one edge, so the connected basin has exactly $v-1$ edges. Unused slots add a vertex and an edge there or stay outside it. Removing a leaf just shortens the cyclic traversal, proving by induction that the tree has one tour. Cutting twice therefore connects opposite tests precisely in the accepting case.

## Limits

Multiple successors break the basin argument. Merging unused leaves can connect distinct components. I did not check minimality of the port count.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. A single successor and a connectivity readout are both essential. A positive sum over gauge histories has neither property.
- Sakoda–Sipser state-cost problem (2026-12-27) · PROVED application · Combine the local diagrams with [rank amplification](hub-rank.md). Two different successors at one source can put an undirected test leaf in the wrong basin, blocking direct nondeterministic extension.
