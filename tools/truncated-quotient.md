---
name: Lifting separators through a truncated quotient
does: Converts a weighted quotient separator into a balanced union of a controlled number of allowed connected parts.
use_when: Extra contractions give a simple quotient but the merged fibers cannot be used as separators.
kind: local-to-global
field: Graph algorithms
status: proved
checked: Codex checked the first exit counting argument and survival of large components
source: https://arxiv.org/pdf/2612.36862v1 Definition 37, Lemmas 30 and 38, §5.3, printed pp. 26–27
found: 2026-12-28
---

## Statement

PROVED. Partition a finite graph \(G\) into connected parts. Suppose each component of \(G-Z\) has at most half the vertices and at most \(p\ge1\) distinct neighbors in \(Z\). Contract parts, mark those meeting \(Z\), then contract each connected component of the unmarked subgraph. In the resulting graph \(Q\) give each vertex weight equal to its original fiber size. For any vertex set \(S\) of \(Q\), keep its marked vertices and replace each unmarked member by all its neighbors. The resulting \(\widehat S\) lifts to at most \(p|S|\) original parts. If removing \(S\) leaves components of weight at most \(|G|/2\), the lift of \(\widehat S\) leaves components of size at most \(|G|/2\). Even without this assumption, every larger surviving component lies in a component surviving the original lift of \(S\).

## Why it works

CHECKED. Unmarked quotient vertices form an independent set. Each such fiber lies in one component \(D\) of \(G-Z\). Each adjacent marked fiber meets \(N_G(D)\), by following a path inside that fiber to the first vertex of \(Z\). Fibers are disjoint. Thus replacement costs at most \(p\). A reinstated fiber is now isolated and has size at most half. Every other surviving component avoids the old lift entirely.

## Limits

Both the balance of \(Z\) and the original fiber weights matter. The source uses tree paths as parts and a separate apex detection algorithm. I did not verify the structure theorems or full time bound.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No immediate use. For hyperplane separators on four-dimensional grids, one half-box already has order \(D^3\) neighbors on the cut. The lifting constant would grow with the cutoff.
