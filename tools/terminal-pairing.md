---
name: Universal cycle gluing by pairing refinement
does: Certify that some admissible path cover works for every external pairing without listing all pairings.
use_when: The same ports permit different decompositions into blocks or different path pairings.
kind: construction
field: Hamiltonian graph theory
status: proved
checked: Codex checked the Euler replacement, parity refinement and full-row-span implication
source: https://github.com/lisresearchgroup/math-rsi/blob/3da6afae4dae68728c6274a3561ae4a0385e52a8/papers/ruskey-savage-q6-q7-20261220.pdf pp. 4–5, Lemmas 2–4 and p. 29, Lemma 16
found: 2026-12-22
---

## Statement

PROVED. Give a finite simple graph prescribed edges and a nonempty even set of ports, at most two ports per vertex. An allowed spanning forest contains the prescribed edges and has vertex degrees two minus the port counts. Each path pairs its end ports, including the two at an isolated vertex. Call a block universal if for every outside matching of its ports some allowed forest makes the union of the two pairings connected, counting parallel edges.

Suppose one has candidate partitions into universal blocks with disjoint ports and vertices and all prescribed edges internal. For any fixed outside perfect matching, a partition works by block substitution iff contracting each block gives a connected multigraph of matching edges. **Every** matching has such a partition iff for every choice of one nonempty proper union of blocks per partition, membership in the chosen port sets partitions the ports into cells with at least one odd size. A single-block partition already works. To expand to a simple cycle require the added edges distinct, loopless and disjoint from forest edges, or expand auxiliary pairs by paths with fresh disjoint interiors.

## Why it works

CHECKED. The connected quotient is even. Start with an Euler tour. At each block the outside excursions pair its ports. Replace its transitions by a forest compatible with this pairing, keeping one tour, and proceed. Failure in every partition means one uncrossed cut per partition. Such a matching exists precisely when all cells in the common refinement can be paired internally. Branch on cuts and discard a branch as soon as a cell becomes odd.

Alternative certificate. Rows of the matching connectivity matrix are indexed by forest pairings, columns by external matchings, entries one for connected unions. If selected rows span the full row space over $\mathbb F_2$, no column vanishes since each matching has a cyclic partner. CITED. For $2m\ge4$ ports the rank of the entire matrix over this field is $2^{m-1}$.

## Limits

The refinement test is exact for the offered partitions. Other forests could work even when every partition fails for some matching. No enumeration of five-face cases or cube classification was replayed.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open only as a test of boundary information. Four equal terminal labels paired identically on both sides give two components, while switching a pair joins them. Counts alone lose connectivity. A Wilson contraction also needs representation weights and signs.
- Ruskey–Savage conjecture (2026-12-22) · ARGUED. Test the refinement on higher-dimensional faces before enumerating individual path forests.
