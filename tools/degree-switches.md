---
name: Bounded-degree switches for exact vector balance
does: Convert globally balanced signed choices into local disjoint allocations with one fixed degree vector per list.
use_when: A family of small replacement gadgets needs choices made before the global cancellation is known.
kind: construction
field: Hypergraph decomposition
status: proved
checked: Codex checked the permutation estimate, minimum cut and sign of the swap.
source: https://arxiv.org/pdf/2612.40604#page=32 §9, (14)–(16), Lemma 9.1, pp. 32–33
found: 2026-12-26
---

## Statement

**PROVED** in §9. Fix uniformity \(h\ge3\). Take finitely many lists of at most \(b\) entries. Each entry has type \(t\), sign \(\sigma=\pm1\) and selectable bit \(\ell\). Types have vectors \(v_t=h e_z\) or \(e_x-e_z\) for distinct original vertices \(x,z\). A list may include a designated original edge or omit it, with designated edges distinct across lists. Allow any choices for which
\[
 d(\text{included edge})+\sum_{\text{list}}\sigma\ell v_t
\]
is fixed within the list, with \(d\) the vertex degree vector. There is a fixed pool of auxiliary \(h\)-edges and a bounded family of local pieces per list (bounds depend only on \(b,h\)), all with the same degree vector within each family. For **every** collection of allowed choices with \(\sum_{t\text{ entries}}\sigma\ell=0\) separately per type, one can select pieces partitioning the entire pool and exactly the included original edges.

## Why it works

Use a separate balanced directed multigraph on the occurrences of each type. In- and outdegrees are at most ten and each cut has at least the smaller side's size in outgoing arcs. **CHECKED.** Take ten independent permutations. For \(s\le m/2\), failure on some \(s\)-set costs at most \({m\choose s}{10s\choose s}(s/m)^{9s}\le(10e^2(s/m)^8)^s\). The sum is below one. Remove loops. Unit capacities realize the integer net outflows \(\sigma\ell\) by integral max flow since the demand of either side is bounded by its size and the totals cancel.

Give each arc fresh disjoint edge sets \(A,B\) with \(d(A)-d(B)=v_t\). For a difference use one common auxiliary \((h-1)\)-set completed by \(x\) or \(z\). For \(he_z\) use an \(h\times(h-1)\) array of new vertices. Rows with \(z\) form \(A\), columns form \(B\). At flow zero give \(B\) to the tail and \(A\) to the head. At one swap them. Each list enumerates incident bits with the required divergence. Net change at each occurrence is exactly \(\sigma\ell v_t\). At most \(20b\) incident arc choices suffice.

## Limits

This supplies symbolic pieces. Embedding them in an existing ground set, maintaining codegrees and completing Hamilton cycles take further arguments in §§8–10 that I did not audit.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for reorganizing balanced polymer terms. First ask whether each degree-preserving switch also preserves the signed intertwiner weight. Degree equality alone fails to specify SU(2) coupling channels, and the auxiliary edges need not be local on the lattice.
- Hypergraph design decompositions (2026-12-26) — useful when an absorbing family must remain valid after a regular deletion.
