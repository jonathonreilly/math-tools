---
name: Permutation network for exact degree constraints
does: Encode arbitrary prescribed local degrees in one sparse perfect-matching instance.
use_when: A dense port-to-slot gadget is used only to choose a prescribed number of interchangeable ports.
kind: construction
field: Combinatorics
status: proved
checked: CHECKED here by endpoint balance and explicit reverse routing including degree zero and one. No use of the paper's matching solver.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-Linear-Time-Maximum-Cardinality-Matching-in-Sparse-General-Graphs-September-24-2026/main.pdf §9 linearithmic permutation network and §10 linearithmic factor reduction
found: 2026-12-22
---

## Statement

PROVED · A simple graph \(G\) with \(n\ge1\) vertices, \(m\) edges and integer \(0\le f(v)\le d_v=\deg v\) has an edge subset of degrees \(f(v)\) iff a constructible, possibly empty, simple graph of size \(O(m\log(n+2))\) has a perfect matching. Build and decode in \(O(n+m\log(n+2))\) word operations with logarithmic-size identifiers.

## Why it works

PROVED · Put one port at each end of each edge, joined across that edge. At every positive-degree vertex use a fresh permutation network on \(s\) wires, the least power of two at least \(d_v\). For \(s=1\) take one position. Otherwise connect both inputs of each consecutive pair to the corresponding input in each of two half-networks, and symmetrically connect their outputs to output pairs. A requested permutation induces a degree-two bipartite multigraph on input and output pairs. Alternating each cycle between the two copies routes it recursively by vertex-disjoint paths. Parallel pairs cause no difficulty.

Split every position into an input and output joined by an idle edge and realize each directed arc by an output-to-input edge. Attach ports to distinct inputs. Attach one forced leaf at each of \(d_v-f(v)\) distinct outputs.

CHECKED · In a perfect matching each position either uses its idle edge or uses both halves externally. Transitions cancel when subtracting counts, so forced leaves determine the number of attached ports. The remaining cross edges give exactly \(f(v)\). Conversely route the unused incidences to those outputs by extending a bijection to a permutation. Keep just those paths, match their endpoints and transitions, and use idle edges elsewhere. An isolated vertex needs nothing. A single position allows an empty route. The size recurrence doubles on half-size plus linear overhead.

## Limits

This preserves existence and recovers witnesses. Paths can have multiple realizations, so counts and statistical weights are not preserved. The construction uses edge subsets, with no encoded large multiplicities.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use for partition sums without a weight-preserving version. As a quick test, in a two-wire network with both outputs forced, either permutation serves the same chosen port subset. This already destroys unique decoding in the reverse direction. Failed for naive counting.
