---
name: Trapping high-degree path tips in a short terminal segment
does: Finds a large set of alternative endpoints whose entire neighborhoods lie in one short segment.
use_when: A longest cycle has disjoint paths growing from its roots and a terminal degree above half the circumference.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED by Codex the two-route bound, the minimization order and the endpoint injection.
source: https://arxiv.org/pdf/2612.41053v1 §4 Lemmas 4.2 and 4.4(ii), pp. 10–13
found: 2026-12-26
---

## Statement

**PROVED.** In a finite simple graph $H$ let $Q$ be a longest cycle of order $s\ge3$. Choose mutually vertex-disjoint paths $P_v$, one starting at each $v\in Q$, ending at $u_v$, with trivial paths allowed. In order, maximize covered vertices, minimize trivial paths, then minimize the sum of endpoint degrees in $H$. Suppose $P_v$ is nontrivial and $d_H(u_v)>s/2$. Write $W$ for the last $\min(s,|V(P_v)|)$ vertices. The set $A$ of endpoints of spanning paths in $H[W]$ starting at the first vertex of $W$ satisfies
$$A\subseteq W\setminus\{v\},\quad s/2<|A|\le s-1,\quad N_H(u)\subseteq W,\quad d_H(u)\le |A|\quad (u\in A).$$

## Why it works

**CHECKED.** Every neighbor of a tip is covered, by maximality. For a nontrivial tip $u$, weight each root $w$ by $a_w=|N(u)\cap P_w|$. Each positive root has a route of at least $a_w$ edges to $u$ using its own path and a last incident edge, or its entire path at the home root. If at least two weights are positive, a gap between successive positive roots has length at least their weight sum, by replacing the gap. Summing gives $2d(u)\le s$.

Reordering $W$ with its start fixed preserves both earlier objectives. The third makes every resulting tip at least as high in degree. Thus each has neighbors only on its path, and a neighbor before $W$ would close a cycle longer than $s$. Reverse the tail after each neighbor, joining it to the old tip. The distinct successors become possible tips, including the old tip itself.

## Limits

Arbitrary path families lose the first extension argument. Mere coverage optimality need not propagate the degree threshold to rotated endpoints. I did not verify the full Jung equality classification.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. Extremal path length and degree give no bound on the weighted multiplicity of Wilson surfaces.
