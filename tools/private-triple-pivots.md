---
name: Private pivots in graded deformation equations
does: Reduces weight minus one adjoint cohomology to neighborhood containment and independent triples.
use_when: A sparse linear system has variables indexed by a vertex and an edge whose union identifies one equation.
kind: counting
field: Graph Lie algebras
status: proved
checked: Codex traced the pivot and independent-row projection, and checked the single-edge case.
source: https://arxiv.org/pdf/2612.33761 §6 Definition 6.7 and Theorem 6.8 pp. 17–19
found: 2026-12-22
---

## Statement

PROVED — For any field and a finite simple graph with \(n\) vertices and \(m\) edges, give vertices degree 1 and edges degree 2. Brackets of ordered vertex pairs are their distinct oriented edge generators, zero for nonedges. All edge generators are central. Let \(i_3\) count independent triples and \(P\) count pairs \((\{b,c\},w)\) where \(bc\) is a nonedge and \(N(w)\subset N[b]\cup N[c]\) (open neighborhood on the left, closed on the right). Then the weight \(-1\) part of degree-two adjoint Chevalley–Eilenberg cohomology has dimension
\[
P + m\big(nm-\tbinom n3+i_3\big).
\]

## Why it works

Write an alternating cochain as vertex-pair output \(\alpha\) in vertices and vertex-edge output \(\beta\) in edges. A coboundary from an edge-to-vertex map uniquely zeros \(\alpha\) on edges. The only possible rows are vertex triples, with equation
\(\sum_{\rm cyc}([a,\alpha(b,c)]+\beta(a,[b,c]))=0\).
For an independent triple the output edge can touch at most one of its vertices. Projection to \(aw\) kills exactly the forbidden \(\alpha(b,c)_w\) coordinates. The other triples each have a \(\beta(a,bc)\) coordinate for each output edge that belongs to no other row. Solve these pivots last, over any characteristic.

CHECKED — There are \(nm^2\) scalar \(\beta\)'s and \(m(\binom n3-i_3)\) pivots. For one edge on two vertices the two vertex-edge outputs are unrestricted after fixing the vertex pair, agreeing with dimension two.

## Limits

Repeated bracket labels invalidate row ownership. The formula counts infinitesimal classes. Integrability requires further equations. No Lean archive replayed.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. A link occurs in several plaquettes. Before attempting elimination in loop identities, exhibit a variable occurring in just one remaining row and check that its inverse coefficient is bounded uniformly. Untested.
