---
name: Reconnecting arc lifts across a capped boundary
does: Lift a connectivity argument past endpoint constraints using half twists and two-edge detours.
use_when: Surgery decreases intersection but can destroy the prescribed endpoints or disconnect the complement of a pair.
kind: local-to-global
field: Surface topology
status: proved
checked: Codex checked the half-twist detour in annulus coordinates, the parity invariant and the cut-and-reglue step. Isotopy extension is a standard input.
source: https://arxiv.org/pdf/2612.35657v1 §2 Proposition 2.1, Lemmas 2.2–2.5, pp. 4–9, Figs. 6–9
found: 2026-12-26
---

## Statement

PROVED. On a compact connected oriented surface $S$ of genus $g\ge1$ with $b\ge1$ boundary circles, mark distinct points $x,y$, on different circles if $b>1$. Use isotopy classes relative to the endpoints of unoriented simple proper nonseparating arcs from $x$ to $y$. Join distinct vertices if they have representatives with disjoint interiors and connected complement of their union. This graph is connected.

CITED. Connectivity was known. The reusable feature is that the boundary half twist generating the ambiguity of a lift is realized by two edges, even though it exchanges the marked points and is outside the pointwise boundary stabilizer.

## Why it works

PROVED. For $b=1$ cap to a closed surface with one marked point $p$. Work first with simple based loops from $p$ to $p$ and adjacency by disjoint interiors. At the first intersection along the desired loop, cut the current one into two and close each along a parallel copy of the traversed segment. Their mod-two classes sum to the old class. Keep a nonzero class, hence a nonseparating loop. In minimal position the intersection count strictly drops. A disjoint final pair supplies the last edge.

Blow up $p$ to a circle of directions. Smooth the loop at $p$, leaving an unordered antipodal endpoint pair. This pair varies in $\mathbb{RP}^1$. Rotations supported in a collar give local trivializations of the projection from such arcs to their pairs. CITED isotopy extension and the component sequence of this fiber bundle. Two lifts of one capped class differ by powers of the monodromy, a half twist $h$.

CHECKED construction. Give the collar coordinates $(s,t)\in(\mathbb R/2\mathbb Z)\times[0,1]$, outer boundary $t=1$. Straighten the two ends of $a$ to $s=j$ for $j=0,1$. Use $s=j+t$ for $h(a)$ and $s=j+(1+t)/2$ for the bridge. These bridge ends miss both pairs for $t<1$. On the inner surface cut along $a$ join the two bridge starts by a simple arc. They are on distinct resulting boundary circles, so cutting along it preserves connectivity. Relative to either old pair the bridge endpoints alternate after a small separation at the outer circle. Cutting first along that old arc and then along the bridge therefore keeps the surface connected. Iterating connects the entire fiber through vertices off the fiber.

PROVED. For disjoint capped loops arrange the four ends into consecutive pairs, one end from each loop in each pair, and merge to $x,y$ without interior intersections. Alternating ends imply adjacency. For a separating pair the cut component between the two arcs with one boundary has positive genus, since a disc there would identify the capped vertices. Insert a new $x$–$y$ arc through a handle of this component. CHECKED. Cutting that component along the inserted arc keeps it connected. Gluing back either old seam reconnects it to the other component, proving both required edges.

For $b>1$, surgery directly keeps the branch joining distinct circles. Such an arc is nonseparating. For a disjoint pair with disconnected complement the two cut components have genus sum $g$ by Euler characteristic. Use the same detour in one of positive genus.

## Limits

ARGUED. A surjective vertex map alone does not lift paths. One needs paths between representatives of adjacent fibers and connectivity between arbitrary representatives within the ambient graph. Unordered endpoints matter for the half-turn. On a planar surface the handle detour can fail.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A detour could connect configurations modulo gauge without controlling a single Boltzmann weight. Test the congestion and action cost of one lifted move as the cutoff changes. Pure connectivity supplies neither.
