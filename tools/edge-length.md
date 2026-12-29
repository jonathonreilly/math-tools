---
name: Recognizing edges by specializing lengths to one
does: Separate arc variables by integer evaluations in a lifted triangulation without computing denominators or generating cycles of flips.
use_when: Coordinates obey Ptolemy exchange and there is a triangulation adapted to each candidate label.
kind: rigidity
field: Surface cluster algebras
status: proved
checked: Codex proved the undecorated disk calculation and separation criterion. The tagged extension was not checked
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fomin-shapiro-thurston.html §§4–6 and §3, EN 3.11–3.12, embedded proof notes on Cluster.Farey.exists_seedRule
found: 2026-12-28
---

## Statement

CHECKED (ordinary arcs). Triangulate a convex polygon. There are unique positive lengths on all sides and diagonals equal to one on each side and each triangulation edge, satisfying
$$L_{ac}L_{bd}=L_{ab}L_{cd}+L_{ad}L_{bc}$$
in cyclic order $a,b,c,d$. They are integers, and **only** edges of the triangulation, including sides, have length one. This also holds on a triangulated ideal disk with distinct cusp endpoints in cyclic order if every finite set of endpoints belongs to a finite convex subpolygon tiled by its triangles, and every chord between cusps outside the edge set crosses an edge. The lengths are invariant under triangulation symmetries, so descend to orbits.

Consequently suppose labels have well-defined rational coordinates in a common field, and every triangulation chart admits specialization at all edge lengths one giving these lifted lengths on all labels. In characteristic zero, if for every two different labels there exists a chart containing exactly one of them as an edge, the coordinates are injective. For example, this separating condition follows if every label occurs and every edge can be flipped, changing only that label.

## Why it works

CHECKED. Root the tree of triangles at any boundary side. Give that ordered side primitive vectors $(1,0),(0,1)$. Recursively insert the sum of two neighboring vectors at the vertex of the triangle on their interval, then work on each remaining interval. The slopes are strictly ordered and consecutive endpoints of each constructed triangle have determinant of absolute value one. Take absolute determinants between all pairs. The two-by-two minor identity gives Ptolemy. Conversely, to compute a missing chord split at a crossing with an edge. The four new chords have fewer crossings, since they run on one side or the other in the two subpolygons. The divisor is one. Induction proves uniqueness, integrality and the lower bound two at the first crossing. Uniqueness on larger finite polygons gives compatibility and symmetry on the disk. Evaluating equal rational functions at a common regular point cannot give one and a larger integer in characteristic zero.

PROVED (source). Lifted lengths supply coordinates before choosing a flip path. Once labels are separated and local flips give seed mutation, connectedness reaches every chart. Conversely every mutation path lifts if each edge flips with the prescribed label. This is why the argument does not require a presentation of the cycles of flips.

## Limits

For the rational-coordinate consequence work in characteristic zero. The hypotheses on the disk and common chart evaluations are essential to this proof. A plain length cannot distinguish two tags on the same underlying arc. The article uses a second choice of length at a puncture and a separate treatment of closed once-punctured surfaces. I did not verify these extensions or existence of every required lifted chart.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. A scalar specialization can exclude equality of two candidate loop coordinates but gives no bound on their relative sizes under the Wilson measure. The test also fails if the allowed changes of coordinates do not separate their incidences.
