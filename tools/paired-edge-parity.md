---
name: Forcing a third colour by splitting a four-valent vertex
does: Converts parity for separated edges into a second Hamilton decomposition with a prescribed local pairing.
use_when: A unique two-colour solution would violate parity for same-cycle incidences but passes all different-cycle parity tests.
kind: construction
field: Graph theory
status: proved
checked: Codex checked the smoothing bijection and the forced third colour by hand.
source: https://doi.org/10.5281/zenodo.25647058 §2, Lemmas 3–5 and Theorem 2, pp. 2–3.
found: 2026-12-26
---

## Statement

PROVED. In a finite simple 4-regular graph, the number of unordered decompositions into two Hamilton cycles respecting a given pairing of the four edges at one vertex is even. In a simple \(k\)-regular graph with \(k\ge4\) and a perfect 1-factorization (each pair of matchings forms a Hamilton cycle), any prescribed two colours at a vertex lie there on a Hamilton cycle using a third colour somewhere.

## Why it works

CITED and reproved in the source, Thomason's parity theorem says the number of decompositions separating two specified distinct edges in a loopless 4-regular multigraph is even. The proof counts deficiencies from degree two in an exchange graph for adjacent edges, then propagates mod two along an edge chain.

CHECKED. Delete the vertex and join its four distinct neighbours according to the pairing, retaining the identities of new edges even when parallel. Decompositions separating these two new edges expand bijectively to the desired ones. In the union of any four colours there is already the paired decomposition. A second one must change the cycle through the specified pair, since its complement is forced. The only Hamilton cycle confined to those two colours is their entire union.

## Limits

The distinction between paired and separated is essential. For two vertices with four parallel edges the paired count is one and smoothing produces loops. I did not independently reconstruct every exchange state.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. An even diagram count need not give signed cancellation or equal weights.
- Sheehan's uniquely Hamiltonian graph conjecture (2026-12-26) — ARGUED, limited. At degree four test whether a candidate cycle has Hamiltonian complement first. A disconnected 2-factor already defeats this application.
