---
name: Optimal path systems with a flexible closing interval
does: Forbid whole intervals of exterior path lengths by joining disjoint chains through arbitrary unused vertices of a clique.
use_when: An exact cycle length is forbidden and a single longest detour can overshoot it.
kind: rigidity
field: Ramsey theory
status: proved
checked: CHECKED by Codex on consecutive targets, the minimum-path tie and the overshoot bound for large cliques.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cycle-clique-Ramsey-numbers-September-25-2026/Cycle-clique-Ramsey-numbers-September-25-2026.pdf §6 closing and optimality, §7 replacing incoming paths, §8 small increases, §9 extension rule
found: 2026-12-26
---

## Statement

**PROVED.** Let \(G\) be finite simple, contain no \(C_{k+1}\), and have a clique \(Q\) of order \(3\le t\le k\). A system consists of simple paths between distinct clique vertices, each with a positive number of interior vertices, all outside the clique and disjoint across paths. The endpoint edges are distinct and form a linear forest on \(Q\). Let \(h=k+1-t\). Maximize the total number \(L\) of interiors subject to \(L<h\), breaking ties by minimizing the path count \(e\). Include the empty system among candidates. Write \(S\) for the clique and selected interiors.

Every competing system with \(e'\) paths, \(v'\) distinct incident clique vertices and \(A\) interior vertices avoids
\[
 L+\mathbf1_{e'\ge e}\ \le A\le\ k+1-v'.
\]
If also \(9\le t\le k\le 2t+1\), any system consisting of a subset of the selected paths plus one new path with **total** \(L+d,\ 1\le d\le6\), forces \(L=k-t\), retains every old path and has all old amounts at least \(d\). The new path has exactly \(d\) interiors.

## Why it works

For \(A<h\) use the two optimizations in order. Otherwise expand every nontrivial chain, insert \(k+1-v'-A\) of the unused clique vertices as singletons and join the resulting paths cyclically via clique edges. The interval says exactly that this many are available. One expanded path alone closes by its endpoint edge.

Orient each chain. Represent its start by itself and every later clique vertex by the first interior vertex of the path entering it, counted from its predecessor. A path between two representatives with \(d\ge1\) interiors outside \(S\) gives a system of total \(L+d\). Remove both incoming edges that exist and connect the targets by the two retained interior segments and the new path. Deleting the later incoming edge separates even consecutive targets in one chain. Neither target now has degree above one before the join.

**CHECKED.** For the large-clique clause, maximality forces \(L+d\ge h\). Choose a minimal subcollection of the competitor with amount at least \(h\). It includes the new path. Write its amount as \(h+j\) and count \(r\) paths. Closure forces more than \(t-j\) incident vertices, so \(1\le j\le5\) and \(2r\ge t-j+1\). Minimality forces every amount at least \(j+1\). If all are at least \(j+2\), the old paths alone imply
\[
 (t-j-1)(j+2)\le 2L\le2t+2.
\]
The left side is concave in \(j\) and the excess at the endpoints is \(t-8,\ 5t-44\), both positive. Drop a path of amount exactly \(j+1\) to get \(h-1\). Maximality now gives \(L=h-1\), and the tie-break gives \(r-1\ge e\). Hence all paths were kept and \(j=d-1\).

## Limits

The interval needs a linear forest, including no repeated endpoint edge. Branching or a closed component can make it impossible to insert the unused vertices. The stronger clause does not follow for arbitrary \(t\) or increments above six. The clique here need not be maximum, though the ball application uses a maximum clique.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Joining arbitrary endpoints for free would require all closure edges to be available with controlled weights. Already a pair of distant sites on a periodic lattice has no such edge.
- **PROVED — cycle versus clique Ramsey problem.** Pair with [exterior balls](forbidden-balls.md). In the large case the only short representative paths have \(d=2,3,5\), by \(d\lceil(t-d)/2\rceil\le k-t\le t+1\) and \(d\ne1\). They must join chain starts. This leaves many pairs of representatives with separated balls. **ARGUED** for other cycle versus clique ranges, check whether \(k\le2t+1\) can still be obtained before using the stronger clause.
