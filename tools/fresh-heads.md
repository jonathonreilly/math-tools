---
name: Positive arc certificates with fresh vertices
does: Certify a path bound for unrestricted finite digraph order by branching on forced outgoing neighbors.
use_when: A degree condition forces witnesses but no bound on the total number of vertices is available.
kind: computation-to-proof
field: Extremal digraphs
status: proved
checked: Coverage induction and eight root shapes by Codex (hand check)
source: https://hexagonmath.org/2612.09515v1 §§2–5, cover lemma
found: 2026-12-29
---

## Statement

PROVED reduction. For loopless finite nonempty digraphs of minimum distinct outdegree 3 or more, directed girth at least 5, seek a simple path on 13 vertices. It suffices to close the following eight roots by finite trees. A root is two directed cycles of sizes $a,b\ge5$ joined by a directed connector with $t\ge0$ new internal vertices, $a+b+t\le12$, requiring $a\ge b$ only if $t=0$.

Use only required arcs on injectively labeled vertices. Reject a path on 13, a cycle disjoint from one root cycle longer than the **other**, or a connector either way with more than $t$ internal vertices outside both. At a label with $h<3$ known heads choose $3-h$ distinct additional heads. Remove the tail, known heads and labels reaching the tail by 1–3 required arcs. Intersect with any supplied 12-vertex paths ending there. For each allowed number of fresh heads take all remaining old-label subsets of the complementary size, introducing fresh labels once up to renaming. Any such 12-vertex path forbids fresh heads. Empty choice closes a node.

## Why it works

CITED Thomassen gives disjoint cycles in a terminal strong component. Maximize their total size, then the connector length. Traversing the cycles opened at departure and arrival yields $a+b+t$ vertices. If $t=0$ both directions exist by strong connectivity. CHECKED. The root counts by $t=0,1,2$ are $4,3,1$. In a realization, partition the chosen heads by membership in the current image. An excluded head makes a short cycle or an extended path. Unseen heads extend the injection, giving a child. Induct up the finite tree.

## Limits

Search need not terminate in other problems. Absence of an arc in a node says nothing. The eight witness trees and the reported Lean result were not replayed.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen for continuous amplitudes.
- Caccetta–Häggkvist conjecture (2026-12-29), ARGUED, untested. A local certificate for short cycles would need a way to encode the order-dependent degree threshold. Fixed-size roots alone miss that dependence.
