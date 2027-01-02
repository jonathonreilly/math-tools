---
name: Coxeter diagrams from all vertex links
does: Reduce the noncommutation pattern of a regular colored triangulation to an empty graph or a cycle.
use_when: Deleting any color leaves a connected spherical residue on the full group.
kind: rigidity
field: PL topology
status: proved
checked: CHECKED the loop relations and leaf exclusion by hand.
source: https://arxiv.org/pdf/2612.37195v1 Lemma 3.1 and Cor. 3.2, pp. 8–9 and §5, pp. 14–15
found: 2026-12-28
---

## Statement

PROVED. Let $G$ be finite with distinct nonidentity involutions $\tau_0,\ldots,\tau_n$, $n\ge3$. On its colored Cayley graph glue one labeled $n$-simplex per vertex along equally labeled facets opposite $i$ for each color-$i$ edge. Suppose this gives a closed connected PL manifold and every single-color deletion leaves a connected graph. For every $i$, the other generators present $G$ as a finite Coxeter system, with exponents $\operatorname{ord}(\tau_j\tau_k)$. The diagram on all colors joining just noncommuting pairs is edgeless or a chordless spanning cycle.

## Why it works

CHECKED. Each deletion now describes a vertex link, a sphere of dimension at least two. In its dual complex a kernel word is a closed edge walk. The simply connected 2-skeleton reduces it by backtracks and face moves. Those are precisely the involution relations and alternating two-color words of length twice the order of the product. CITED finite Coxeter diagrams are forests, so every vertex deletion is a forest. A leaf would commute with everything except its neighbor, yet the deletion of that neighbor generates the whole group. Thus an edge forces a cycle, which can miss no vertex and have no chord.

## Limits

Simple connectivity of the links and a free transitive group action are essential to this presentation proof. Repeated colors have a separate suspension argument. I did not check the entire classification of labeled cycles and manifolds.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. Local commutation diagrams for plaquettes need not generate the same group after any deletion.
