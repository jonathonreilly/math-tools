---
name: Sparsity of minimum unpaired path systems
does: Get degeneracy and external degree bounds independent of the lengths of many paths.
use_when: Path ends may be reassigned, and two paths may have the same prescribed start.
kind: construction
field: Graph minors
status: proved
checked: Codex checked a cycle of suffix exchanges including a loop and repeated starts.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-linear-list-coloring-bound-in-terms-of-the-Hadwiger-number-September-23-2026/paper.pdf §6, unpaired path minimization, §7, deleting a history of paths
found: 2026-12-26
---

## Statement

PROVED. In a finite simple graph take disjoint vertex sets $A,B$. Minimize total length over a nonempty feasible class of either (i) two paths per $A$ vertex to globally distinct vertices in $B$ with no intersections except prescribed repeated starts, or (ii) $q$ disjoint paths from any $q$ distinct vertices of $A$ to any $q$ distinct vertices of $B$. In (i) set $q=2|A|$. No source–target pairing is prescribed. Write $U$ for the union. There are no internal visits to $A\cup B$. Outside vertices have at most three neighbors per path. The graph induced by $U\setminus A$ in (i), or $U$ in (ii), is $2q$-degenerate.

## Why it works

PROVED. An internal $A$ in (i) would meet another path start. Otherwise truncate at internal terminals. Four neighbors along a path yield a two-edge shortcut, or a shorter prefix or suffix if the outside vertex is an eligible terminal. In an induced subgraph of minimum degree above $2q$, mark the first two of its vertices on every path (or the only one). Each first vertex has a neighbor beyond the marks. Draw an arrow to the path containing that neighbor. A directed cycle allows simultaneous replacement by prefixes through first marks, the arrow edges and the corresponding target suffixes.

## Limits

CHECKED. Each suffix starts at least two original edges after the prefix on its own path. Even a one-arrow cycle saves length. Repeated starts were omitted from the induced subgraph, so no new intersections arise there. Prescribing the targets or adding edges after minimization invalidates the proof. In the source the original paths must be kept in the deletion record after rerouting.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct pressure use. Shortest paths say nothing about the entropy of the longer paths in an expansion.
