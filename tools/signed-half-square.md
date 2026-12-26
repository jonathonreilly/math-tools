---
name: Signed half-square with a negative triangle guard
does: Converts a bipartite target of negative girth six into a loopless target for unsubdivided signed graphs.
use_when: Subdividing preserves an edge product but a homomorphism might collapse the endpoints.
kind: local-to-global
field: Graph homomorphisms
status: proved
checked: CHECKED by Codex for sign descent, loop removal and the six-bit metric
source: https://arxiv.org/pdf/2612.41257#page=3 (§3, Proposition 1, Theorem 2 and Corollary 3, pp. 3–4)
found: 2026-12-26
---

## Statement

**PROVED using a CITED bipartite theorem.** Every finite simple planar graph with edge labels $c\in\{0,1\}$ has odd-weight six-bit vertex labels $x_v$ with $d_H(x_u,x_v)=2+2c(uv)$. Modulo complement this gives a signed target of size 16. In that convention an edge has sign $(-1)^c$ and switching at a vertex flips all incident signs.

**CITED (Theorem A).** Signed bipartite planar graphs with no negative cycle shorter than six map after switching to complementary pairs of six-bit words. Chosen representatives at distances one and five give positive and negative edges respectively.

## Why it works

Subdivide every edge, factoring its sign. Old vertices in each component map into one parity class, made odd by a translation. Two-step paths descend because the middle switch cancels. A negative closed walk would lift in the six-cube from a word to its complement and needs at least six steps. Thus two paths of length two between the same vertices cannot disagree in sign. The resulting distances are two and four, with positive loops from backtracks.

**CHECKED.** Apply this whole procedure to the graph first enlarged by a fresh negative triangle on each edge, drawn next to it. Equal endpoint images would give a positive loop times a return of length two, always positive. Drop the auxiliary vertices. Complementing the switched representatives exchanges two and four, absorbing all switches.

## Limits

Requires planarity for the borrowed theorem and preservation under triangle attachment. I did not check the cited packing result or the eight Wagner graph cases in §4.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. A negative central sign can detect a collapsed walk but cannot encode general noncommuting plaquette holonomy.
