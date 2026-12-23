---
name: Density amplification by separated doublings
does: Raises average degree and prescribes connectivity while preserving short cycle lengths and a homomorphism density inequality.
use_when: A starting graph has spare distant vertices and a local obstruction to adding edges.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked the two-stage degree control and fold map
source: https://hexagonmath.org/2612.05846v1 §2.3, Lemma 2.2 (5–6)
found: 2026-12-22
---

## Statement

PROVED · In the doubling step it suffices that a finite simple graph \(J\) is \(k\)-connected, \(k\ge1\), and has \(2k\) vertices at pairwise distance greater than an integer \(L\ge1\). For any \(D>0\) one can build \(H\) with connectivity exactly \(k\), average degree at least \(D\), the same chromatic number and the same set of cycle lengths through \(L\). For some \(u=2^j\), \(e(H)=ue(J)\) and \(t(H,W)\ge t(J,W)^u\) for every symmetric measurable \(W:[0,1]^2\to[0,1]\). Here \(t\) integrates the product over edges on independent uniform vertices. Fixed independent vertex sampling laws also work if copied with the labels.

## Why it works

CHECKED · Glue two copies on a separated set \(Q\) of size at least \(k\). A mixed cycle traverses two distinct glued vertices. Folding preserves old distances and colorability. Conditional on the shared variables, the integral becomes the second moment of the old conditional density. The degree gain factor is \(1/(1-|Q|/(2v))\), where \(v\) is current order.

Raise \(D\) to an integer exceeding the initial maximum degree. First glue on half the \(2k\) spare vertices. Both copies of the other half together are again separated. Repeating grows order by \(v\mapsto2v-k\) without reusing a glued vertex. Once \(v>2kN,\ N=\sum_{i=0}^L(4D)^i\), while average degree is below \(D\) take a maximal separated set among vertices of degree below \(2D\). Its balls cover over half the vertices, so \(|Q|>v/(2N)>k\). Maximum degree stays at most \(4D\), and the gain is uniformly above one. Finally glue on exactly \(k\) separated vertices to produce the cut.

## Limits

Order can be enormous. Short cycle counts need not be preserved. I did not check the initial high-girth graph existence inputs.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. A Wilson torus has prescribed incidence and degree. Folding produces the wrong geometry and a second moment in the lower-bound direction.
- Sidorenko's conjecture · ARGUED · Transfers a known density lower bound to these bipartite doubles. It needs a seed.
