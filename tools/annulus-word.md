---
name: Annular crossings from a reduced graph word
does: Force connected fibers for every edge of a nontrivial boundary word, including edges invisible in homology.
use_when: A continuous map on an annulus takes values in a graph and its loop can backtrack.
kind: local-to-global
field: Topology and geometric combinatorics
status: proved
checked: Codex checked the separation argument, cancellation of grid edges and the power obstruction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Euclidean-plane-is-not-five-colorable-September-23-2026/paper.pdf §7, graph words and annular crossings
found: 2026-12-26
---

## Statement

PROVED. Take a closed disk centered at $x$ and remove an open disk containing $x$ whose closure lies in the first disk's interior. For a continuous map of the remaining annulus into a finite connected simple graph, let $W$ be the nonempty cyclically reduced edge word of the oriented inner circle. For each midpoint $p$ of an edge of $W$, some compact connected component of the inverse image of $p$ meets both boundary circles.

## Why it works

PROVED. A loop of winding $d\ne0$ maps to the free class of $W^d$. Cyclic reduction of a nonzero power retains every edge, whereas the graph punctured at the midpoint retracts to the graph with that edge removed. No such loop can miss the fiber.

CHECKED. Otherwise its compact fiber splits into disjoint compact parts containing the inner and outer contacts respectively. Indeed in a compact metric space a component is the intersection of clopen neighborhoods, and two compact contact sets can be separated by finite intersections and unions of these. Add the closed inner disk to the first part. Take every square of a fine translated grid meeting that union, with $x$ off grid lines. The union lies inside the outer disk and avoids the second part. Its boundary misses the first part too since all squares touching even a corner are included. Cancel shared oriented edges to get closed walks of total winding one, a contradiction.

## Limits

The fiber can be very irregular. The conclusion requires neither smoothness nor an arc in the fiber. A nonempty word can have zero signed edge counts, so a homology test alone would miss some applications. This does not supply the map or prove nontriviality of the boundary loop.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A graph-valued order parameter with a protected nontrivial word would be an extra input. SU(2) itself is simply connected, and topological crossing by itself gives no quantitative energetic cost.
