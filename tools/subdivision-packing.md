---
name: Reducing a nested extremum to shortest maximum path packings
does: Computes the loss of independence inside maximum dissociation sets after one subdivision of every edge.
use_when: A secondary optimum counts matched vertices and the original host has only degrees two and three.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED by Codex — recomputed the component gain and verified that closest-pair replacement preserves both objectives.
source: https://hexagonmath.org/2612.09619v1 §5, once-subdivided graphs
found: 2026-12-28
---

## Statement

PROVED. Let $H$ be finite simple undirected, with all degrees 2 or 3, $m$ edges, and $G$ obtained by inserting one vertex on every edge. Allow collections of pairwise vertex-disjoint induced paths of positive length in $H$, with no edges between paths, host-degree-two ends and host-degree-three internal vertices. Let $r$ be the largest number of paths and $L$ the least sum of edge lengths at that number, with zero for the empty collection. Then $\alpha(G)=m$. The largest set $D$ inducing maximum degree at most one has size $m+r$, and the largest independent subset achievable within such a maximum $D$ has size $m-L$.

## Why it works

Fix selected old vertices $X$. Choose all new vertices on edges missing $X$, none on internal edges, and one on a crossing edge per old vertex that has such an edge. CHECKED. Each component $C$ of $H[X]$ gains over the all-new solution
$$|V(C)|-|E(C)|-\sum_{v\in C}(\deg_H(v)-\deg_C(v)-1)_+.$$
Remove nonpositive components and reoptimize. Positive components are trees gaining one each, every vertex having at most one outside neighbor. Choose two closest host-degree-two vertices in each tree. The induced path between them has the required degrees. With $s$ branching vertices and $t$ tree-degree-two vertices of host degree three, the tree paid $s+2+t$ induced edges. The path pays at most that many since it has at most $s+t$ interiors. A path of length $l$ pays $l+1$ edges. Removing one endpoint per induced edge yields the formula. Independence alone follows since $|X|$ old vertices forbid at least $|X|$ new ones.

## Limits

The closest pair may include a nonleaf. End degrees are in the host. The finite attachments for the different all-orders extremal theorem were not enumerated here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. The four-dimensional lattice does not have the subdivision or degree structure.
