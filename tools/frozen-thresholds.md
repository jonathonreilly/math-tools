---
name: Recovering a flip graph from shortest paths and frozen thresholds
does: Classify all connected components and undirected isomorphism types without enumerating every perfect matching.
use_when: Integer potentials obey difference constraints but only some coordinate changes are legal moves.
kind: construction
field: Planar matching theory
status: proved
checked: CHECKED by hand, least witness for an implication, ideal intervals and reversal ambiguity
source: https://arxiv.org/pdf/2612.35803v1 Lemmas 2.1–2.3 and 3.1, Theorems 5.2–5.3, pp. 3–6 and 8–10
found: 2026-12-26
---

## Statement

PROVED ([§§2–3](https://arxiv.org/pdf/2612.35803v1#page=3) and [§5](https://arxiv.org/pdf/2612.35803v1#page=8)). Let \(G\) be a finite connected simple plane bipartite graph with a perfect matching \(M_0\). Vertices of its resonance graph are perfect matchings, adjacent when their symmetric difference is a single bounded facial cycle. Orient primal edges black to white. Across edge \(e\), put dual arcs from left to right of cost \(m_e=1_{e\in M_0}\) and reverse of cost \(1-m_e\). For directed distance \(d\), outer face \(o\), use events \((f,k)\) for bounded faces and integer \(-d(f,o)<k\le d(o,f)\). Order by
\[
 (f,k)\preceq(g,t)\iff k\le t-d(f,g).
\]
Collapse mutual implications to a poset \(P\). Freeze a class unless it consists of one event whose face has simple cycle boundary. Let \(B\) be the induced frozen poset. For each lower ideal \(J\) of \(B\) set
\[
 Q_J=P\setminus(\downarrow_P J\ \cup\ \uparrow_P(B\setminus J)).
\]
There is one resonance component per \(J\), the undirected cover graph of the ideals of \(Q_J\). For each \(Q_J\) take the multiset of connected components of its comparability graph, recorded as posets up to individual reversal. The outer multiset of these multisets is a complete invariant of the resonance graph.

## Why it works

A matching differs from \(M_0\) by a circulation with edge value \(h_L-h_R\) and \(h_o=0\). The binary bounds on \(m_e+h_L-h_R\) are the dual difference constraints. CHECKED the least heights imposing \(h_g\ge t\) are \(\max(-d(x,o),t-d(x,g))\) at face \(x\) by triangle inequalities. Thus the order encodes exactly the implications. Ideals give prefixes of face thresholds, recovering heights. Legal flips toggle just one unfrozen class.

CHECKED fixing \(J\) forces its downset in and the opposite upset out. They are disjoint by ideality, leaving precisely the ideals of \(Q_J\). Their graph distance is symmetric difference by deleting maxima then adding minima. The empty and full ideals form a diameter pair. Any image of them consists of complementary ideals, hence unions of whole comparability components. Reverse those required to restore the empty root. Rooted distances recover inclusion and principal ideals recover the poset.

## Limits

The event count is at most \(q(q+1)/2\) for \(q\) bounded faces, but the frozen ideal list can be exponential. Keep multiplicities, including isolated components. I did not check the sharper elementary size bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED negative test for a height-based move set. A nonempty frozen poset immediately rules out irreducibility in a model with this reduction. In four dimensions divergence-free data need not be differences of scalar face heights, and the Wilson dynamics has no such reduction here.
