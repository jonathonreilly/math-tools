---
name: Bounding facet distance by the support of a dual cycle
does: Controls primal facet distance through a connected component of a dual cycle even with unbounded cell degrees.
use_when: A nonsimple polytope has dual cells of unbounded complexity but boundary cancellation is available.
kind: bound
field: Polytope combinatorics
status: proved
checked: Codex checked the neighbour injection and threefold path count by hand.
source: https://doi.org/10.5281/zenodo.25647656 §5, Lemma 12, p. 9.
found: 2026-12-26
---

## Statement

PROVED. On the boundary of the polar of a full-dimensional \(n\)-polytope containing the origin inside, take an integral cellular \(p\)-cycle, \(1\le p\le n-2\). Join supported \(p\)-cells when they share a facet. For a component of \(s\) cells, any two vertices in their union have distance at most \(3^{p-1}s\) in the full polar edge graph, equivalently the original facet adjacency graph.

## Why it works

CHECKED. Each facet of a supported cell needs a second supported cell for cancellation. They are distinct, since two different facets cannot both lie in the same proper intersection. On a shortest component path every supported cell is in at most three closed path-vertex neighbourhoods, else it shortcuts the path. Thus the sum of one plus the facet counts along the path is at most \(3s\). For \(p=1\) use the edge path directly. For larger \(p\), pick connecting vertices on shared facets. Within each path cell use its boundary cycle of dimension \(p-1\), whose facets are connected, and apply induction. Summing gives the stated factor.

## Limits

No bound for arbitrary connected chains with uncancelled boundary. This estimates diameters, not volumes of individual dual cells. The exponential factor is dimension-dependent.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. Connected vortex surfaces already have a size cost for spanning the box. Test a sheet of minimal area first. The missing input is its probability.
- Gromov's normal angle bounds (2026-12-26) — PROVED application in the source. In the nonsimple case diameter permits covering by boxes but does not give the simple-case volume power.
