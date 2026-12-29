---
name: Solving short-face chains by a boundary parity
does: Compute all normal nimbers and misère outcomes of a path family by counting occurrences minus components.
use_when: A move deletes two one-use boundary spots and can split a path at either neighbouring junction.
kind: counting
field: Combinatorial game theory
status: proved
checked: Codex derived a single parity change formula in place of the move table.
source: https://hexagonmath.org/2612.06822v2 §§2–3 boundary demotion and chain theorem
found: 2026-12-26
---

## Statement

PROVED. Use the planar single-boundary game in which each live spot has one life. Joining two distinct spots of a cyclic face kills them everywhere and replaces the face by the two open intervening lists, each with the same fresh one-life spot appended. Ignore faces with fewer than two entries, treating the remaining occurrence of any former shared spot as local. Start with a disjoint union of paths of faces. Each adjacent pair shares exactly one spot, distinct for each junction. All other spots are local. Internal faces have size three, endpoints two or three, singletons one to three. If $W$ counts boundary occurrences and $c$ counts paths, every play length has parity $(W-c)\bmod2$. This bit is the normal nimber and zero means a first-player win in misère play.

## Why it works

CHECKED by counting cuts. Keep an isolated length-one face as an inert component if convenient, since it adds zero to $W-c$. A move in a triangle leaves a length-two face after pruning the fresh singleton. If $k$ of the two killed spots were junctions, $W$ drops by $1+k$ and $c$ rises by $k$. A length-two face disappears, so $W$ drops by $2+k$ and $c$ changes by $k-1$. Both decrease $W-c$ by $1+2k$. The remaining faces form paths because the shrunken face has at most one junction and a neighbour losing a junction becomes an endpoint. Terminal value is zero. Every move flips the bit, so induction by minimum excluded nimber proves the result.

## Limits

Branching or a longer face breaks closure. The paper's separate period-three reduction needs a two-leaf zero-nimber premise. Checking a finite range of that premise cannot prove the infinite one.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no application seen. The invariant determines parity, with no control of weighted multiplicities.
