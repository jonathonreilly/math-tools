---
name: Adjacent merging under a three-color crossing constraint
does: Find an interval decomposition with polynomially many admissible boundary states despite unbounded cut size.
use_when: A fixed dyadic hierarchy identifies conflicts but its own splits can be infeasible.
kind: local-to-global
field: Graph algorithms
status: proved
checked: Codex checked the direction change, laminar separation and state count.
source: https://arxiv.org/pdf/2612.36119v1 pp. 4–9, Definition 3.2, Lemma 4.2, Theorems 4.3 and 5.1
found: 2026-12-28
---

## Statement

PROVED · A linearized circular word of $2n=2^h$ positions uses each of $n$ symbols twice. Chords join equal symbols and cross if endpoints alternate. Fix a proper three-coloring of the crossing graph. Use all dyadic blocks of positions, including singletons. Call an interval good if between every block inside it and every block disjoint from it all joining chords have at most one color per block pair. Every partition into two or more consecutive good intervals admits an adjacent good merge. Thus any legal sequence starting at singletons extends to the whole word. At any proper interval at most $3^{6h}$ colorings of the chords with exactly one endpoint inside are both proper on those chords and good.

## Why it works

CHECKED · If every merge fails, choose for each gap a mixed pair of blocks witnessing failure. The inner block spans exactly that gap, as both old parts were good. The outer block spans at least one other gap for the same reason. Point toward the outer block. A right arrow followed by a left arrow must occur. The four witness blocks span disjoint nonempty gap sets, hence by dyadic nesting they are disjoint. Their order alternates between the two pairs. Complete crossing requires disjoint palettes, impossible for two mixed pairs with three colors.

The tree of dyadic blocks meeting both sides has at most $1+2(h-1)$ nodes, giving at most $2h$ maximal one-side blocks. Index inside and outside blocks in circular order starting with the interval. For one color, increasing inside endpoints force decreasing outside endpoints, so at most $2h-1$ distinct pairs occur. Across three colors there are fewer than $6h$ occupied pairs, determined by the word. Color each occupied pair once. Try all adjacent splits and match colors of shared chords, testing crossing conflicts and lists.

## Limits

Four colors allow two disjoint mixed palettes. The fixed blocks test goodness, while the merge tree depends on the coloring. I did not audit runtime optimizations. The full interval has one empty boundary state.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use seen. A multiscale boundary compression based on this lemma would first need an ordering where crossing forces palette exclusion. General four-dimensional plaquette incidences have no such rule.
