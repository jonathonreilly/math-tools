---
name: Compressing free path ends into two grid slots
does: Reduce edge contacts of two path families to a grid with just two free coordinates between consecutive bend lines.
use_when: Every segment has a bend endpoint and segments in each family are edge-disjoint.
kind: computation-to-proof
field: Graph drawing
status: proved
checked: CHECKED (Codex) by reconstructing the slot assignment and checking preservation of the sole possible nonadjacent perpendicular crossing.
source: https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/25026611_bend_numbers_complete_bipartite/files/bend_kmn.pdf pp. 14–16, §6.2, Lemma 12
found: 2026-12-28
---

## Statement

PROVED in the six-by-seven application. CHECKED the size-independent part. Take two families of simple rectilinear grid paths with two or three bends each, paths within each family sharing no unit edge. If $h$ horizontal and $v$ vertical lines carry segments, use coordinates $0,\ldots,3v-1$ and $0,\ldots,3h-1$ with used lines at $3i+1$ on each axis, indexing from zero. All bend counts, path simplicity and interfamily edge contacts can be preserved.

## Why it works

CHECKED. Each free endpoint affects only its own segment. Snap exterior endpoints to the single exterior slot. On a line in an interior gap, normalize to $[0,3]$. Each family either covers it with one segment, misses it, or enters with at most one piece from each end. Write the pieces as $[0,u],[v_A,3]$ and $[0,w],[z,3]$, suppressing absent pieces. Same-side constraints require $u\le v_A$, $w\le z$ when present. The strict crosses $z<u$ and $v_A<w$ cannot both occur. Assign $(u,w,v_A,z)$ the values $(2,1,2,1)$ for the first, $(1,2,1,2)$ for the second, $(1,1,2,2)$ otherwise, ignoring missing entries. A full side uses the whole gap. Contacts from the same end persist automatically.

Endpoint comparisons with every perpendicular used line are unchanged. The only possible nonadjacent perpendicular intersection on a three-bend path is between its first and last segments. It occurs at such a line crossing, so simplicity survives.

## Limits

CHECKED. Touching at a point is allowed between different paths. The rules would fail for vertex-contact graphs. A straight segment wholly inside a gap would require another argument. The finite SAT exclusions in §6.4 were not replayed.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Moving endpoints would change plaquette weights.
- Minimum grid size for edge-intersection representations (2026-12-28) — ARGUED a sharp local test for one free slot is a required strict cross inside a gap.
