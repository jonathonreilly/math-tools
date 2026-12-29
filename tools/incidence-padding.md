---
name: Padding through private incidences
does: Realizes a whole interval of orders for a connected uniform hypergraph with a forbidden short Berge path.
use_when: An extremal construction has too few vertices but its incidence graph has spare cycles.
kind: construction
field: Extremal hypergraph theory
status: proved
checked: CHECKED by Codex including the endpoint collision when the length equals the rank.
source: https://hexagonmath.org/2612.07630v1 §3, pp. 7–8, endpoint completion and padding
found: 2026-12-28
---

## Statement

**PROVED** in §3 for \(8\le k\le r\). The argument below also works for \(2\le k\le r\). Suppose \(H\) is simple, connected, \(r\)-uniform, with \(n\) vertices, \(m>0\) edges and no Berge path of length \(k\) (distinct successive vertices joined by distinct edge labels containing each consecutive pair). For every integer \(n'\in[n,1+m(r-1)]\) there is such an \(H'\) of order \(n'\) with the same \(m\).

## Why it works

**CHECKED.** In the bipartite incidence graph a simple path with \(k\) edge labels as its first, alternating and last nodes uses \(k-1\) internal vertices. Each endpoint edge has a spare vertex. Their union has at least \(r+1\) vertices by simplicity, so at least two remain and one can choose distinct ends. Thus absence of a Berge path is equivalent to absence of such a label-ended path. Fix a spanning tree. For each non-tree incidence in turn replace that vertex in its edge by a fresh vertex of degree one. This leaf cannot occur internally on a label-ended path. The tree still connects the old nodes and the new vertex certifies the changed edge is unique. The number of substitutions available is \(rm-(n+m-1)\).

## Limits

**CHECKED.** At \(k=r+1\) the internal vertices can exhaust one end. At \(k=r\) repeated edges could leave the very same last choice at both ends. The paper's separate long-path extremal cases were not exhaustively checked.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen. Splitting incidences changes the link integration constraints. In extremal problems try it before building a separate example for each residue class.
