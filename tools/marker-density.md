---
name: Marker density test for connected graphs
does: Decide connectivity of every restriction of a discontinuous graph from its projected tree and its marked leaves.
use_when: A graph meets compact obstacles on Cantor levels and the target has many cut points.
kind: construction
field: Geometric topology
status: proved
checked: CHECKED by Codex via retractions at two cuts and a Baire argument on one compact level.
source: https://github.com/Javilop/erdos-910-connected-sets/blob/8c3d98564cf575658559db47ce42edc6194e16b9/paper.tex §§2–3 connectivity lemma, §§4–5 for constructing heights
found: 2026-12-26
---

## Statement

PROVED. Form a metric tree \(T\) from an interval, recursively attaching one interval at each of a countable dense set of interior sites per interval. Use summable positive lengths, path distance and the union of all finite generations. Write \(E\) for the original ends and free child ends. In a second path space \(W\), glue copies of \(\mathbb R^d,\ d\ge2\), by attaching a new origin at each rational vector, skipping the attaching origin in each child. Again take the union, without completion. Let \(M\) be the gluings.

Suppose \(f^{-1}(M)=E\) for \(f:T\to W\). On each parametrized interval start with its ends and successively fill each closed gap with a scaled ternary Cantor set, retaining previous points, giving levels \(C_n\). For each \(n\ge1\) demand that every compact \(K\subset C_n\times(W\setminus M)\) whose projection has relative interior meets the graph at an interior interval point. For \(|S|\ge2\), the graph over \(S\subset T\) is connected iff \(S\) contains its joining arcs and every \(S\cap f^{-1}(m)\), \(m\in M\), is dense in \(S\).

## Why it works

CHECKED. In any relatively open patch of a convex \(S\), take a spine segment with margin, avoiding the finitely many side trees longer in total than the margin. Cut at two order-two points. Collapsing the outsides to their cut graph points is continuous by closed pasting. If connected, the resulting height image contains all nonmarkers by testing constant heights on small clopen Cantor pieces. It must cross every gluing.

Conversely extend a separation to disjoint open sets in \(S\times W\) by comparing distances. Their projections overlap by convexity. Find two constant nonmarker heights in opposite sets on an open patch. Join them by a path meeting finitely many markers (in each copy choose an intermediate point off countably many lines). Shrink the patch once per marker by density and openness so the marker heights are covered throughout. On a compact clopen Cantor piece inside the patch, the uncovered part over each compact nonmarker subpath projects to a closed set with empty interior by the graph test. Countably many such subpaths suffice. Baire gives a fiber with the whole path covered, contradicting separation.

## Limits

Density uses original leaves, even after pruning. Baire is applied on a compact level, never on the possibly incomplete tree. I did not verify the simultaneous homeomorphisms or dimension calculation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evident quantitative use.
- Planar version of Erdős 910 (2026-12-26) · Open in the source. An embedding preserving all restricted graph topologies would be needed. A continuous injective projection alone need not preserve inverse continuity.
