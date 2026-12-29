---
name: Charging sparse generators by their projected labels
does: Exclude short sparse binary presentations using the cost of rows with repeated projections.
use_when: A large minimum-weight subspace is supported on a core and a few extra columns carry the rest.
kind: counting
field: Binary cycle spaces and CSS codes
status: proved
checked: CHECKED by Codex by a per-label count, a translate bound and parity accounting
source: https://doi.org/10.5281/zenodo.25649755 §4 Lemma 7 and the rest of p. 5
found: 2026-12-26
---

## Statement

PROVED, extracted form. In a binary row space let the subspace supported on N core columns have dimension r and nonzero weights at least four. Let projection to the other columns have rank b. If generators with column loads at most three exist and \(b\le2\), any basis selected among them uses at least \(4r-2b\) core incidences. Hence \(4r-2b\le3N\).

If \(b=3\), a selected basis contains at most four rows having at most one core entry and nonzero exterior projection. In a simple graph realization in which all rows are even subgraphs, if t vertices have odd degree in the ambient graph then total basis load is at most \(3|E|-\lceil t/2\rceil\).

## Why it works

CHECKED. Restrict exterior projections to b independent information positions. Label each basis row by those bits. A zero label costs four. Rows with the same nonzero label have pairwise core weights summing to at least four by independence. At multiplicities 0,1,2,3 the maximum savings relative to four per row are bounded by 0,4,4,6. For b=2 let j count 11. Each singleton label occurs at most \(3-j\) times. For \(j=0,1,2,3\) the savings are at most 12,12,12,6. Thus subtract at most \(6b\) from \(4(r+b)\). For b=3 any one, two or three light rows cannot sum to projection zero. Their labels are distinct and disjoint from their translate by any one of them, hence at most four. Finally at an odd-degree vertex the sum of loads is even and capacity odd. Each unused incidence pays at most two vertices.

In the paper the core is a complete graph on ten vertices with \(N=45,r=35\). With at most five extra edges, at least five core vertices retain odd degree nine. For \(b\le2\) the bound gives at least 136 core uses against capacity 135. Any triangle has at most one core edge, since a triangle entirely on core vertices violates the weight floor. For \(b=3\), at most four basis rows are triangles. Thus at least \(4(35+3)-4=148\) total uses are needed against at most \(150-3=147\). For \(b\ge4\) the extra edges support at most seven triangle rows, giving at least 149 uses.

## Limits

Row operations need not preserve sparsity. Select actual generators. The graph count needs a simple graph and, for the paper's triangle application, at most one core edge per triangle row. I did not verify all construction rows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A cycle generator count does not estimate amplitudes or transport in the nonabelian model.
