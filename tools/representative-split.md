---
name: Forcing two rainbow paths by exchanging representatives
does: Use minimum degree in every color transversal to force a near-spanning path and repair its split with unused vertices.
use_when: The absence of a low-cost deletion forces high minimum degree even after exchanging the edge that represents a color.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED by hand, forced alternating positions and the two-spare-vertex repair
source: https://arxiv.org/pdf/2612.35802v2 v2 Lemmas 3.4–3.5 and 4.2, pp. 18–20 and 30–31
found: 2026-12-26
---

## Statement

PROVED ([Lemmas 3.4–3.5](https://arxiv.org/pdf/2612.35802v2#page=19) and [4.2](https://arxiv.org/pdf/2612.35802v2#page=30)). In an arbitrary edge coloring of \(K_n,\ n\ge2m,\ m\ge3\), assume every spanning subgraph choosing exactly one edge per color has minimum degree at least \(m-1\). There is a rainbow path on \(2m-1\) vertices and a rainbow disjoint union \(P_{2a}\cup P_{2b}\) for every \(a+b=m,\ a,b\ge2\). If \(n>2m\) one may also take \(a=1\). Here rainbow means all edges across both paths have distinct colors.

## Why it works

Maximize the largest component of a representative graph. If all orders were at most \(2m-2\), neither side of a bridge could have fewer than \(m\) vertices by minimum degree. Thus exchanging the representative for an intercomponent edge enlarges the maximum. In a large component a longest path shorter than \(2m-1\) closes to a cycle by the endpoint degree sum and then extends.

Take the resulting path \(P\), \(a\le b\). If the desired split fails, the longest outside path \(Q\) has order \(r<2a\). CHECKED each endpoint misses the first and last \(r\) positions of \(P\) and cannot see consecutive positions. Its degree is at most \((r-1)+(m-r)\), so equality forces precisely \(r+1,r+3,\ldots,2m-r-1\) and all other vertices of \(Q\). For \(2\le r\le m-2\) insert \(Q\) between the first two such positions, replacing one vertex. For \(r=m-1\) both targets have order \(m\). Rotating \(Q\) and exchanging it with either arm of \(P\) makes each arm and \(Q\) a clique together with the center. Join two arms with one new edge, deleting its representative. One arm stays complete for extending across that edge, and the third arm plus center loses at most one edge.

For \(r=1\) swap outside vertices into odd positions. This forces all edges between even positions and the complement. Prepend a complement edge and alternate, avoiding its old representative by ordering the even positions. CHECKED for \(a=1,\ n>2m\), outside vertices must be independent and see exactly the even positions. Reserve the edge from the first vertex to one spare. Replace the odd endpoint of any conflicting edge on the remaining path by a second spare.

## Limits

One high-degree representative alone does not justify the first exchange. I did not verify all exceptional orders in the extremal theorem or replay the author's separate Lean project.

## Tried on

- Anti-Ramsey problems for mixed parity forests (2026-12-26) — ARGUED try the saturated neighborhood argument. Kill if the outside path need not be shorter than half the target. Untested.
- Yang–Mills (2026-12-26) — ARGUED no use seen.
