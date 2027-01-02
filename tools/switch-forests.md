---
name: Two forests of ordered switches
does: Lower-bounds the number of Hamiltonian cycles by counting classes of paths on opposite sides of an edge order.
use_when: Local swaps generate many commuting squares so a raw count of switches overcounts.
kind: counting
field: Planar graph theory
status: proved
checked: CHECKED by the reader for the parity of triples, the two forest bounds and the class splitting count.
source: https://arxiv.org/pdf/2612.37713 §2 Theorem 2 and Lemma 2.1 pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a finite simple 4-connected planar triangulation. For each edge $uv$ its common neighbours are $a,b$. Require a vertex $z$ outside $\{a,u,v,b\}$ adjacent to none of them for each edge. Fix a total edge order. In $G-\{u,v\}$ take all Hamiltonian paths oriented from $a$ to $b$. Count classes $f_-(uv)$ by agreement on the order of every nonedge pair and every edge preceding $uv$. Define $f_+$ using following edges. The count of undirected Hamiltonian cycles is at least
\[
1+\tfrac12\sum_{uv}(f_-(uv)+f_+(uv)).
\]
If the path set is nonempty and there are $k$ edges listed so that at each step two paths agree on all previous edges but reverse this one, the two counts for that $uv$ sum to at least $k+2$.

## Why it works

CHECKED. For each minus class choose one path $P$ and join the cycles obtained by closing it through $uv$ in either order. In a purported cycle of switches take the least label $uv$. Orient throughout by the independent triple $a,z,b$. Only a switch of $uv$ changes the order of $u,v,z$, so consider two consecutive such switches, with intervening walk on the same side. For each internal $t$ the order of $u,v,t$ returns. At most one of $ut,vt$ exists, so both switch counts are even. If $x,y$ change relative order, the triple $u,x,y$ forces an odd count of $xy$. Thus every disagreement is a later edge, contradicting distinct representatives. Reverse order for the second forest. The splitting list remains valid on either subsequence of earlier or later edges, each split adding at least one class.

## Limits

The remote vertex anchors orientation. Without it this proof needs repair. The later near-triangulation, separator and discharging arguments supplying many splits were not fully audited.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No physical estimate seen. Counting distinct configurations does not control their weighted contribution.
- Barnette's conjecture (2026-12-26) — ARGUED, no direct transfer. In a bipartite graph the required triangles are absent. A replacement move must preserve an orientation witness.
