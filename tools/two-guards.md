---
name: Charging terminal survivors to two distinct dead vertices
does: Bound the size of a sparse marked set on a surface even when both incident edges go to one neighbour.
use_when: A loopless embedded multigraph has degrees two and three and each region touches at most one marked survivor.
kind: counting
field: Topological graph theory
status: proved
checked: Codex checked the double-edge exception using both sides of the third edge.
source: https://hexagonmath.org/2612.06821v1 §2 lower move bound
found: 2026-12-26
---

## Statement

PROVED in the terminal graph proof. In a finite loopless multigraph drawn on a surface with the ordinary disk neighbourhood at every vertex, let every vertex have degree two or three. Suppose no complementary region is incident to two distinct degree-two vertices. Then $2n_2\le n_3$, counting degrees with multiplicity. In a terminal Sprouts graph with $p$ initial spots and $m$ moves, $n_2=3p-m,\ n_3=2m-2p$, hence $m\ge2p$.

## Why it works

CHECKED. A degree-three vertex guards a survivor if some incident edge has both sides in regions incident to that survivor. It cannot guard two different survivors since any two local half-edges share a corner. Each neighbour of a survivor is a guard. If the two neighbours coincide at $u$, both sides of the third edge at $u$ are adjacent to the doubled pair. Follow that edge to a second guard. Its endpoint differs from $u$ by looplessness and from the survivor by degree. It cannot itself survive. Orientation reversal merely swaps the sides.

## Limits

The double edge is why counting distinct neighbours alone fails. At degree four nonconsecutive edges need not share a corner. The upper bound on play length and realizations of every length are separate statements.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. High-valence flux networks need not obey the unique-survivor condition.
