---
name: Alternating tour recovery from connected integral flow
does: Trade cyclic colour order for connectivity and a prescribed divergence without increasing metric length.
use_when: The cost of a transportation solution is good but degrees and alternating order are difficult to encode.
kind: construction
field: Metric optimization
status: proved
checked: Codex checked walk merging, orientation switches and the tree lower bound.
source: https://hexagonmath.org/2612.08216v1 §2, tour recovery lemma and tree corollary
found: 2026-12-26
---

## Statement

PROVED. In any metric take equal nonzero finite numbers of red and blue labelled terminals, allowing coincident locations. A tour visits each label once in alternating cyclic order (two labels use an edge twice). Its minimum length equals the least total length of a finite multiset of directed unit arcs, with connected underlying undirected graph on all terminals and used auxiliary vertices, and outdegree minus indegree $+2$ on reds, $-2$ on blues, zero elsewhere. On a weighted tree metric the value is
$$2\sum_e w_e\max(1,|\Delta_e|)$$
on the minimal spanning subtree, where $w_e$ is edge length and $\Delta_e$ the colour imbalance on one side.

## Why it works

CHECKED. Orient all tour edges red to blue. Conversely pair incoming with outgoing half-edges until exhausted. The leftover pair at each terminal consists of two outputs or two inputs. These pairs define closed undirected walks. If two walks meet, swap outgoing halves of two ordinary pairs, or swap a half of the exceptional pair with the same kind in an ordinary pair. There is at most one exceptional pair there. The swap merges walks without changing exceptional types. In the final walk the traversal direction relative to the arrows reverses exactly at exceptional pairs. Their colours therefore alternate. Shortcut all other visits. On a tree an imbalanced cut forces the directed multiplicity and a balanced cut needs one in each direction. Choosing exactly those copies realizes every divergence.

## Limits

ARGUED. Crossings in space do not provide connectivity. Nonintegral flows do not supply half-edge pairings. The recovery time is polynomial in the expanded arc count. I did not verify the complete dissection algorithm.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. A Wilson character expansion permits branching intertwiners and does not impose these two exceptional half-edges at each vertex.
