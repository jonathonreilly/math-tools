---
name: Lifting independent trees with position-preserving connectors
does: Transfer completely independent spanning trees to a doubled cluster graph using only their internal labels.
use_when: Local copies share a position coordinate and connections between clusters form a matching.
kind: construction
field: Graph theory
status: proved
checked: Codex checked the internal direction argument and two-hop connectivity by hand. No Lean replay.
source: https://doi.org/10.5281/zenodo.25653858 (pp. 3–5, Lemmas 2.1–2.2 and §2.3)
found: 2026-12-26
---

## Statement

PROVED. Let \(V=\mathbb F_2^n,\ n\ge1\), with cube edges joining vectors differing in one bit. Suppose \(k\ge1\) edge-disjoint spanning trees have pairwise disjoint sets of internal vertices (degree at least two). Equivalently their paths for each fixed endpoint pair share no internal vertex, assuming edge disjointness (CITED Hasunuma criterion). The same number exists on vertices \((b,l,h)\in\{0,1\}\times V^2\). At \(b=0\) allow cube moves of \(l\), at \(b=1\) cube moves of \(h\), and everywhere allow flipping \(b\).

## Why it works

CHECKED. Put \(p=l+h\). Each cluster with inactive coordinate fixed is a cube in \(p\). For tree \(i\) copy that tree within every cluster and allow flips only at \(p\in S_i\), its internal set, or all positions if \(k=1\). If \(k\ge2\), \(n\ge2\). An internal set contained in one bit half would make every vertex on the opposite half a leaf attached across that bit. This uses every crossing edge, impossible for the next tree. Internal vertices are connected, so \(S_i\) contains a pair differing by each unit vector.

A flip at position \(p\) maps cluster label \(c\) to \(c+p\) on the opposite side. Two flips at chosen positions realize any one-bit change, moving inside clusters as needed. This connects the entire graph. Extracting a spanning tree cannot create new internal vertices. The distinct copies are edge disjoint and their internal vertices still have disjoint positions.

## Limits

ARGUED. The construction also works if the differences of allowed positions generate the cluster group and the same translation rule holds. Without generation the cluster graph may split into cosets.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Edge-disjoint routing alone gives no probabilistic independence of Wilson observables.
