---
name: Forcing a third move by synchronizing tight swaps
does: Produces bounded-degree and regular recoloring examples where the sum of sharp two-vertex costs is unattainable.
use_when: Equality fixes one endpoint choice on each matched edge and alternating cycles can transmit that choice to many gadgets.
kind: counterexample
field: Graph reconfiguration
status: proved
checked: CHECKED by Codex the transmitted implication, ordering of forced moves, tournament argument and degree completion.
source: https://arxiv.org/pdf/2612.41364 §4, Claims 1–2 and Lemma 5, PDF pp. 5–6, §5 pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. For integers \(\Delta\ge4,\ \Delta+2\le k\le2\Delta-2\) there is a connected graph of maximum degree \(\Delta\) on \(n=3k\,k!\) vertices with a perfect matching and two proper \(k\)-colorings at distance at least \(3n/2+1\) under single-vertex proper recolorings. There are connected \(\Delta\)-regular examples on \(2mn\) vertices, \(m\ge\Delta-2\), with distance at least \(2m(3n/2+1)\).

## Why it works

CHECKED construction. A label \(a\to b\) records the two endpoint colors of one vertex. Adjacent reversed labels form a swap edge. They need at least three changes between them, so equality at \(3n/2\) makes one vertex change once and the other twice on every edge in **any** perfect matching of swaps.

For each permutation \(p_1,\dots,p_k\), make a path \(x_1,\ldots,x_{k-1}\) with labels \(p_i\to p_{i+1}\). Add \(w=x_k\) labeled \(p_k\to p_1\). Join it to odd positions and the last position, then to further path vertices to reach degree \(\Delta-1\). The initial \(\lceil k/2\rceil\) neighbors suffice to display all colors across the two endpoints. Use the same positions in each copy. At every \(x_i\), including \(w\), append \(x_i y_i z_i\) with reversed then original label. For each unordered color pair join all corresponding \(z\)'s in one cycle alternating orientations, possible by reversing cyclic permutations. All edges are proper at both endpoints. The maximum degree is \(\Delta\), since ordinary path vertices have degree at most four. Two distinct color pairs occur as consecutive pairs in some permutation, so the cycles are connected through the blocks.

Use every \(x_i y_i\) and alternate cycle edges for a perfect matching. Both cycle matchings are possible, so equality alternates once and twice around each cycle. Orient each color pair toward the target of its once-changing \(z\)'s. If \(z_i\) changes once, \(y_i\) needs two changes, hence \(x_i\) changes once. The tournament has a directed Hamilton path by inserting each new vertex before the first vertex it beats, or at the end. Choose the corresponding permutation block.

All its path vertices must change exactly once, in reverse order since each wants its successor's original color. Before they start, \(w\) must vacate \(p_k\). It cannot take \(p_1\) until they finish. With at most two changes its intervening color must avoid both colors of every adjacent path vertex. Their union exhausts the palette, a contradiction.

For regularity take \(m\) ordinary and \(m\) label-reversed copies indexed cyclically. For each original vertex of deficit \(r=\Delta-d\), join its ordinary copy \(i\) to its reversed copies \(i,\ldots,i+r-1\) modulo \(m\). These edges preserve propriety and fill all deficits, since \(d\ge2\). A degree-two vertex has \(r\ge2\), ensuring connectivity. Projecting any recoloring to each copy sums the lower bounds.

## Limits

The propagation relies on exact equality. A single unit of slack can break alternation on a cycle. The construction spends factorially many vertices to cover all possible path orders. For \(k>2\Delta-2\) the center no longer has the required number of available neighbors.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A pressure estimate with small positive slack gives neither a perfect matching of tight equalities nor discrete alternatives forced at zero cost.
- Cereceda's recoloring conjecture (2026-12-26) — ARGUED this is a test for proposed linear strategies. A quadratic obstruction would need robust propagation under many extra moves. The replicated bound here remains linear.
