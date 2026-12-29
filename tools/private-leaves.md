---
name: Private demands on a minimal connecting subtree
does: Forces a minimum number of distinct connectors when hitting and packing first diverge.
use_when: A chordal graph has a tree representation but the selectable objects are subtrees rather than tree nodes.
kind: local-to-global
field: Chordal graph theory
status: proved
checked: CHECKED by Codex — checked the interval greedy step, independent inner sets and the count of three connectors.
source: https://hexagonmath.org/2612.09617v1 §§2–3 and 5, clique demands and connecting subtree
found: 2026-12-28
---

## Statement

PROVED. In a finite connected simple chordal graph of order $n\ge2$, let $C_k(e)$ comprise vertices at distance at most $k\ge1$ from at least one endpoint of edge $e$, with $k$ integral. Write $\tau$ for the minimum vertex hitting number and $\nu$ for maximum number of disjoint such disks. Then $\tau=\nu$ for $n\le3k+5$. At $n=3k+6$ any gap has $(\tau,\nu)=(2,1)$. Through $5k+7$ the gap is at most one.

## Why it works

In a clique tree represent each vertex by its bag subtree. For each edge take the union of subtrees for the inner disk $C_{k-1}(e)$. This demand is hit precisely by subtrees of vertices in $C_k(e)$. Let $m$ be the disjoint-demand packing number, also the minimum node transversal by deepest-top greedy selection. Thus $\tau\le m$. For $m\ge2$ the packed inner disks are mutually anticomplete and each has at least $k+1$ vertices. Leave $k+1$ unselected per disk and select all others. Each unselected component has size $\le k+1$ and touches a selected neighbor within distance $k$ of each internal edge. Thus $n\ge m(k+1)+\tau$.

CHECKED. Project the marks to a smallest connected subtree meeting every demand. A path gives equality by choosing the earliest-ending demand and a hitting vertex interval extending furthest right. No later missed demand can share any hitter with that first demand. Otherwise each leaf has a private demand and needs its own mark. A common hitter of two private demands contains the entire leaf path. With $n\le3k+6$ a gap forces exactly three leaves and marks. Some pair shares a hitter, so $\tau=2,\nu=1$. All three pairs then require distinct connectors outside the three disjoint inner disks, forcing $3(k+1)+3$ vertices.

## Limits

For $m\le4$ and $\nu=1$, two leaf paths cover the entire connecting subtree. For $\nu=2$ in the branching case merge two leaf marks, and for $\nu\ge3$ use $\tau\le4$. For $m\ge5$ the count gives $\tau\le2$ through $5k+7$. Disjoint demands alone need not imply disjoint full disks. I did not verify the isomorphism census.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A periodic lattice has induced long cycles. Triangulating it changes distances and the sizes of separating bags.
