---
name: Counting lost contacts at crowded grid bends
does: Separate unused bends, extra contact components and repeated contacts in a single exact obstruction to path representations.
use_when: A bipartite grid representation has little slack between available segments and required adjacencies.
kind: counting
field: Graph representations
status: proved
checked: CHECKED (Codex) by the extremal endpoint proof, the component accounting and a hand elimination of possible line counts for six by seven. An exhaustive integer scan gave the same four line pairs.
source: https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/24641586_bend_number_K45/files/bK45_v2.pdf p. 5, Lemma 6 and https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/25026611_bend_numbers_complete_bipartite/files/bend_kmn.pdf pp. 8–14, §§4, 6.1, Lemma 10
found: 2026-12-28
---

## Statement

PROVED. Represent $K_{a,b}$ by simple rectilinear grid paths, adjacency meaning they share a unit **edge**. Each has at most $k$ bends. On each of the $h$ horizontal and $v$ vertical used lines form a graph of its maximal nonempty segments, joined when sharing an edge. Write $c_\ell$ for component count, $g_\ell$ for the number of points on that line carrying at least three bends, $g$ for their total over the grid, $t$ for total bends and $r_{ij}$ for segment contacts of an opposite-side pair. Then
$$
h+v+2g+\sum_\ell(c_\ell-1-g_\ell)+\sum_{ij}(r_{ij}-1)+k(a+b)-t
=(k+1)(a+b)-ab.
$$
Each loss is nonnegative and $t\le2hv+2g$. With $(a,b,k)=(6,7,3)$, up to transpose only $(4,5),(3,7),(4,6),(5,5)$ remain.

## Why it works

CHECKED. A cycle’s earliest ending interval forces both neighbors to share its last edge. They are on the same side, impossible by simplicity and disjointness. Thus each line gives segments minus components contacts. At a crowded bend one side uses both incident horizontal edges and the other uses at least one, with turns. No horizontal segment passes straight through. Both sides of the point are occupied, so it separates components. The same applies vertically. Sum over lines and use $\sum g_\ell=2g$. A grid point supports at most four bends.

For six by seven, $h+v+2g\le10$ and $2hv\ge29+h+v$ imply $9\le h+v\le10$ and $g=0$. At sum nine the product must be at least 19, at ten at least 20. Sum ten forces one tree per line, no repeated contacts and all bends used.

## Limits

PROVED further use. For five by ten the paper forces a five-by-five grid of bend points. Spanning contact trees force the single bends to be interval ends in both axes, leaving four corners for five singles. The six-by-seven cases still need external refutations. No SAT runs replayed. Point intersections would invalidate the forest argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Wilson surfaces can branch and overlap on the same side.
- Bend numbers of complete bipartite graphs (2026-12-28) — ARGUED test the two integer inequalities before encoding any coordinates.
