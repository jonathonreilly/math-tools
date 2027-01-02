---
name: Rerouting a spanning path system at a free vertex
does: Open another Hamilton cycle while augmenting a matching without touching prescribed edges.
use_when: Path endpoints must coincide with matched vertices but the two pairings may differ.
kind: construction
field: Hamilton decompositions
status: proved
checked: Codex checked disjointness of the chains, endpoint balance and the two-reversals case.
source: https://hexagonmath.org/2612.09444v2 §3 Pivot lemma, lines 206–276
found: 2026-12-29
---

## Statement

**PROVED.** On a common finite vertex set of size at least three take indexed Hamilton cycles with no repeated ordinary undirected edge. At most one edge per index may be protected, possibly a separately labelled virtual copy parallel to another edge. Partition the edges into remaining cycles, one Hamilton path per opened index, and a matching M of ordinary unprotected edges. Keep protected edges in their own index. Path endpoints are all distinct and together equal V(M). For c outside V(M) choose q ≥ 1 eligible remaining cycles. Let p count protected incidences at c in those cycles and all old paths. At least 2q−p distinct other free vertices z allow opening one eligible cycle and adding cz to M while preserving the conditions. If p=0 one may specify the eligible edge at c to cut.

## Why it works

**CHECKED.** For each old endpoint b follow its path toward c and record the neighbour f(b) just before c, unless the last edge is protected. This is a partial injection. Start at each unprotected eligible neighbour of c. None has a predecessor. Iterate f while matched. The chains cannot merge or loop, so each missing arrow loses at most one start. Delete the initial edge. For each arrow b ↦ f(b) reverse the list on that side of c, exchanging the edge c–f(b) for c–b. The two sides have disjoint vertices, even when both reverse. Changes cancel along the chain except for the final free edge and the two new endpoints.

## Limits

An assigned pairing of endpoints would obstruct the rerouting. Ordinary parallel edges destroy injectivity. The local move does not supply the paper's separate ordered selection lemma or the spanning tree.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. A flux expansion with edge multiplicities and signed recoupling coefficients lacks both simplicity and a weight-preserving reversal.
