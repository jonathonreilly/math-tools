---
name: Planarity from common boundary witnesses
does: Certifies planarity of all bipartite induced minors using connected subgraphs in one disc.
use_when: Intersections across colors cause crossings but every incidence can be moved to the perimeter.
kind: rigidity
field: Topological graph theory
status: proved
checked: Codex checked disjointness after merging and the annulus construction
source: https://arxiv.org/pdf/2612.36828v1 §6.6, Theorem 6.6, (14) and Fig. 12, printed pp. 25–27
found: 2026-12-28
---

## Statement

PROVED in the course of Theorem 6.6. For a finite simple graph \(G\), assign each vertex a connected nonempty subgraph of a common finite graph embedded in a closed disc. Nonadjacent vertices must have disjoint subgraphs. Adjacent vertices must have a common vertex on the disc boundary. Then every bipartite induced minor of \(G\) is planar.

## Why it works

CHECKED. Merge subgraphs by union over each connected branch set. Within either color the unions are disjoint because the model is induced. Choose a boundary witness for each target edge. Two distinct edges cannot share one, since it belongs to at most one union of each color. Keep a tree spanning each union's chosen witnesses, or one point for an isolate. Draw one color per copy of the disc. Join the two boundaries by a cylinder with disjoint vertical segments at the witnesses. Contract each tree on the resulting sphere.

## Limits

Interior intersections alone give no cyclic ordering for the joining segments. The source propagates each adjacent pair through cliques to an extra outer layer. I did not check all wheel constructions.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use for a four-dimensional torus.
- Layered-wheel induced-minor question (2026-12-28) · ARGUED. For the path-layer version in Question 6.5 try to place every adjacent pair on a common outer boundary. Success excludes an induced \(K_{3,3}\) minor. A pair lost at a layer endpoint kills that construction. Untested.
