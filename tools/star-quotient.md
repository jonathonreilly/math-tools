---
name: Lifting treewidth through star contractions
does: Bounds treewidth of every induced minor of bounded degree from narrow star quotients of induced subgraphs.
use_when: A graph has many spokes and its width collapses when centers absorb leaves.
kind: bound
field: Structural graph theory
status: proved
checked: Codex checked bag lifting for arbitrary quotient width and located the use of inducedness
source: https://arxiv.org/pdf/2612.36828v1 §4.1, Lemmas 4.1–4.2, printed pp. 11–13
found: 2026-12-28
---

## Statement

PROVED for \(k=2\). CHECKED in general. Let \(G\) be finite simple. Suppose every induced subgraph \(H\) admits a partition into sets each containing a vertex adjacent to all others in its set. Contract the sets, retaining all inter-set edges, to a graph of treewidth at most \(k\). Every nonempty induced minor \(J\) satisfies
\[
 \operatorname{tw}(J)+1\le(k+1)(\Delta(J)+1).
\]
An induced minor uses disjoint connected branch sets with an edge between sets exactly for adjacent target vertices.

## Why it works

Take \(H\) induced on their union and let \(\rho\) be its contraction. In each quotient bag replace each vertex by all branch labels meeting that fiber. The bags containing one label form a connected subtree since its image is connected. An edge maps to a vertex or edge and is covered. Every label in one fiber lies in the closed neighborhood of the label owning its center. This proves the bound. In the paper the quotient is series-parallel, giving \(3\Delta+2\).

## Limits

A quotient for the whole graph alone need not survive deleting centers. Without inducedness, extra edges need not give neighbors of the target. I did not verify all recursive spoke rules or the separate biclique exclusion.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. A four-dimensional mesh itself has bounded degree and growing width, contradicting the uniform hypothesis.
