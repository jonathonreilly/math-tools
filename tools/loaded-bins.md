---
name: Complete path colors through a loaded tree cut
does: Splits bounded-overload leaf paths into ten capacity-feasible classes while honoring endpoint bins.
use_when: A rounded path packing has additive overload two after fourfold scaling.
kind: local-to-global
field: Combinatorial optimization
status: proved
checked: CHECKED by Codex for merge arithmetic, the overloaded-bin move, and matching precolors. No Lean replay or audit of iterative rounding.
source: https://doi.org/10.5281/zenodo.25653315 §§2.3–2.5 pp. 4–7, Lemmas 2.2 and 2.4, Theorem 2.5
found: 2026-12-26
---

## Statement

PROVED in the paper following Harb. Take a finite tree with positive integer capacities \(u_e\) and a finite indexed multiset of paths between distinct leaves. At a leaf on edge \(e\), assign the incident path ends to \(u_e\) bins, at most six per bin. Each edge joining two nonleaves carries at most \(4u_e+2\) paths. There is a coloring with ten colors, distinct within each bin, with at most \(u_e\) paths per color on each edge. For nonnegative weights one color retains at least a tenth of the weight.

## Why it works

PROVED. The local extension lemma colors a loopless multigraph on bins with ten colors. Forbid \(K_b\) at bin \(b\), where \(|K_b|\le4\) and \(\deg b+|K_b|\le6\). Each edge list has at least its line-graph degree. Parallelism, spare capacity or intersecting forbidden sets gives surplus and greedy coloring from farthest to nearest the surplus.

CHECKED reconstruction of the tight case. The bins incident to edges have degree at least two, and the underlying graph is simple. Choose a terminal block of the line graph, coloring the outside first in decreasing distance from it. Lists left on the block have size at least their internal degrees. A bridge block would have a leaf, impossible by the degree bound. Degree-choosability leaves only a clique or an odd cycle as possible obstructions. A terminal clique from a star has a noncut edge with a degree-one bin endpoint, impossible. A clique from a triangle cannot have just one attachment vertex since any edge meeting the triangle touches at least two of its edges. In a longer cycle a single attachment vertex would create an induced claw, impossible in a line graph. Thus the cycle, possibly a triangle, is isolated. Identical tight lists would require complementary disjoint forbidden sets alternating around that odd cycle, impossible with four forbidden colors at each degree-two bin.

CHECKED. Prune a terminal internal vertex's leaf children, grouping paths crossing the parent edge by old bin. Merge groups of combined size at most six until stuck. If at least \(u+1\) groups remain, the smallest two sum to at least seven and each further group has size at least four, costing at least \(4u+3\). Recurse on the compressed leaf. At most four crossings per old bin allow local extension with their colors forbidden. For \(u=1\) all crossings have distinct colors. Attach their half-edges to one dummy bin, color with empty forbidden sets, then permute the palette to match the prescribed colors.

If \(u\ge2\) and one bin has at least five crossings, move just that bin across the parent edge as a unit-capacity leaf, reusing the old leaf if its only bin moved. Reduce the parent capacity by one and remove the old bin. At least five paths shorten and at most one lengthens. Thus the load drops by at least four and edge count plus total path length falls even if a leaf was added. On undoing the move each color regains at most one crossing. The star case is the local lemma with empty forbidden sets.

## Limits

CITED. The degree-choosability input is classical. The LP application needs a separate additive-two rounding theorem, four copies and private unit leaf edges to prevent duplicate selection within a color. Arbitrary fixed colors at many bins do not meet the hypotheses.

CHECKED. The second case in Lemma 2.2 on p. 5 has a stray \(+1\). For \(q\) groups with smallest size \(s\le3\), the correct expansion is \(s+(q-1)(7-s)=4q-1+(q-2)(3-s)\). The claimed lower bound still holds.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. A plaquette surface can cross a tree cut in many disconnected pieces. Two ends per object and the cut load bound would both need proof before this could split a polymer family.
