---
name: Contracting finite grid maps in a median cover
does: Deduce vanishing higher discrete homotopy from a square-filling cubical model.
use_when: All simple squares are known and the links of the cubical completion are flag.
kind: local-to-global
field: Discrete topology
status: proved
checked: Codex checked the two-skeleton lift, finite convex hull and basepoint preservation by hand.
source: https://arxiv.org/pdf/2612.36548v1 §3.3 pp. 7–9, Proposition 3.9 and Lemma 3.10
found: 2026-12-28
---

## Statement

PROVED. Let \(K\) be a finite connected nonpositively curved cube complex with simple triangle-free one-skeleton \(G\), every simple four-cycle bounding a square of \(K\). Then the discrete fundamental group at \(b\) is \(\pi_1(K,b)\). In dimensions \(n\ge2\) every map of a finite \(n\)-dimensional integer box into \(G\) constant at \(b\) on the boundary contracts relative to that boundary. Graph maps may collapse edges. A homotopy is a finite sequence of graph maps with each vertex staying put or moving along one edge per step.

## Why it works

Every square boundary either backtracks or fills a square. CHECKED this lets the map extend over the simply connected two-skeleton of the subdivided box. Its lift to the universal cover has constant boundary by boundary connectedness. CITED the cover has median one-skeleton and a median graph embeds isometrically in finite subsets of a coordinate set with symmetric-difference metric. Place the lifted basepoint at the empty set. The union \(F\) of image coordinates is finite. Vertices supported on \(F\) form a convex graph of size at most \(2^{|F|}\), since using a fresh coordinate adds two steps. CITED Bandelt retracts this finite median graph from a finite cube. Reset one coordinate per step to the embedded basepoint, retract and project. The first group follows from the cited presentation filling triangles and squares.

## Limits

Continuous contractibility alone gives no discrete retraction. An unfilled four-cycle can obstruct lifting, and a one-dimensional box has disconnected boundary.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Even exact contractibility of an update graph would leave transition weights and bottlenecks uncontrolled.
