---
name: Patching dual colorings across small Tutte barriers
does: Force one perfect matching to contain several prescribed matchings without globally gluing their witnesses.
use_when: Local witnesses agree on a separator and every failure has a bounded-size obstruction.
kind: local-to-global
field: Planar graph theory
status: proved
checked: Codex by hand, color compatibility, short paths and odd-degree contradiction
source: https://arxiv.org/pdf/2612.40745v1, Lemma 2.6, Claims 4–6, pp. 8–10
found: 2026-12-26
---

## Statement

PROVED as part of Claim 5. CHECKED conditional form. Let G be a finite connected plane cubic graph with triangular dual faces and three distinct incident faces at each vertex. Let M_i be a nonempty finite family of matchings. Each has a two-coloring χ_i of the faces of G whose same-color dual adjacencies correspond to a perfect matching containing M_i. Let X_i be the faces incident to ends of M_i. Suppose all χ_i agree on a face set Z and every dual path of length ≤r between X_i and X_j for i≠j meets Z, including length zero. Put U equal to the set of ends in the union. Assume that if G−U lacks a perfect matching, there is a set S in G−U with 3|S|≤r and more than |S| odd components after removing S. Then one perfect matching contains the entire union.

## Why it works

CHECKED. Shared endpoints see the same three colors, so the union is a matching. In a putative obstruction take the at most 3|S| incident faces outside Z. Each induced dual component meets at most one X_i outside Z. Copy that coloring on the component, or any witness if it meets none. Preserve all prescribed X_i colors and the common core. Complete other faces arbitrarily. Same-color edges have odd degree at every vertex and degree one at S and U. U is matched internally. Every odd component needs an edge to S by parity, impossible.

PROVED. To obtain Z, order connected dual pieces and enlarge X_i by the earliest-piece witnesses of length ≤r paths starting there. A colored sunflower of those bounded sets works because the earliest point of a short connecting path belongs to both enlarged sets. In the paper bounded factor cycle count and the absence of nontrivial cuts below four supply the barrier bound.

## Limits

Local agreement without the short-path condition does not justify simultaneous extension. I did not check every planar configuration or the full bound on r.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. To use this on defects one needs a bounded witness for every failure of gluing. A winding constraint invisible in every bounded ball is an immediate obstruction. No direct pressure estimate seen.
