---
name: Moving the unique odd trail away from length one
does: Decompose an odd degree multigraph into trails with one end at each vertex and at most one odd trail of length at least three.
use_when: An incidence labelling needs exactly one free end per vertex and space to exchange trail suffixes.
kind: construction
field: Graph decompositions
status: proved
checked: Codex checked parity, reachability and the singleton exchange by hand.
source: https://hexagonmath.org/2612.07538v1 §5.3, Lemma 11, pp. 9–10
found: 2026-12-27
---

## Statement

**PROVED** A finite connected loopless multigraph in which all degrees are odd and at least three has an edge partition into trails with one endpoint occurrence at each vertex. All lengths are even for even edge count. For odd edge count exactly one length is odd and it can be made at least three.

## Why it works

**CHECKED** For odd size temporarily remove a nonbridge, available by minimum degree. Orient the remaining even number of edges to have even indegrees by repairing a rooted spanning tree from the leaves. Pair incoming edges into length-two trails. Restore the removed edge as a singleton. Join distinct trails whenever a vertex has at least three ends. This preserves parity of end counts and the number of odd trails.

If the sole odd trail is zz′, direct auxiliary arcs from each two-edge middle to both ends. Indegrees are at most one. Some reachable vertex from the singleton ends is internal to an even trail of length at least four. Otherwise the reachable set has at least two outgoing arcs per vertex, all staying inside. Along a shortest path replace azb and zz′ by azz′ and zb. Future middle vertices have not been used. At the longer trail split at the reached occurrence. Append the singleton to one even piece if both lengths are even, or to the shorter odd piece otherwise. The new odd length is at least three and end counts are unchanged.

## Limits

**CHECKED** The edge graph on two vertices with just one edge shows why odd degree alone is insufficient. This argument does not give distinct vertex sums by itself. The later incidence arithmetic was not fully audited.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use identified for a transfer bound. An even-degree lattice cycle has no obligatory end to move.
- Antimagic labelling (2026-12-27) — ARGUED, useful when a singleton prevents pairing odd trails across components.
