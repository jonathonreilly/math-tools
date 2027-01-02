---
name: Pinning vertices by incomparable blocks
does: Turn a minor antichain into a Cantor family of connected graphs with only the identity self-model.
use_when: A model may absorb leaves unless every core vertex can first be pinned.
kind: rigidity
field: Infinite graph theory
status: proved
checked: Codex checked separation, exhaustion of leaves and continuity. Block restriction taken as cited.
source: https://arxiv.org/pdf/2612.37394v1 §2 Lemmas 2.1–2.2, §3 Proposition 3.1 and §4 Proposition 4.2, PDF pp. 4 and 7
found: 2026-12-29
---

## Statement

PROVED · If countable simple graphs have an infinite minor antichain, there is a continuous injection \(x\mapsto H_x\) from binary sequences into connected graphs on \(\mathbb N\) in the edge product topology. A minor model \(H_x\preceq H_y\) exists exactly for \(x=y\), and then every vertex has its own singleton as branch set. A model assigns disjoint nonempty connected vertex sets and realizes required adjacencies by edges.

Start with countably many pairwise incomparable countably infinite 2-connected graphs \(K_t\). To obtain these, suspend antichain members once to make connected components, take unions selecting one from each successive pair, choose countably many distinct selections, then suspend each union twice. CITED · Adding a universal vertex preserves and reflects minor comparison.

## Why it works

PROVED · Index the blocks by a countable tree of countably infinite degree at each vertex. At each node match incident edges bijectively to block vertices. Glue the assigned vertices across each edge. Every core vertex thus separates exactly the two incident blocks through it. Choose disjoint vertex pairs \(a_n,b_n\) in the core and attach a new leaf \(z_n\) at the endpoint selected by bit \(n\).

CITED · A model of a 2-connected graph restricts by intersection to a model inside a single host block. CHECKED · The only possible block for \(K_t\) is itself. Each core branch must meet both its blocks and therefore contain their separator. All core vertices are now occupied. Leaf branches must be singletons since the remaining vertices are independent. Their unique neighbors force both index and bit, so they occupy every leaf as well. Each edge depends on at most one bit, giving continuity and a compact perfect image.

## Limits

Distinct labels only up to isomorphism do not suffice. Incomparability under minors forces the block assignment. The infinite degrees supply a separator at every vertex.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No use seen. Wilson integrations have no analogue here of compulsory branch-set occupancy.
- ARGUED · Seymour's proper self-minor conjecture (2026-12-29) — a bad antichain would give even rigid counterexamples.
