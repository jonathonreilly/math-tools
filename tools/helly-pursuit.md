---
name: Shrinking the reachable ball in a Helly graph
does: Convert simultaneous reachability constraints into one pursuit move that saves a round against every reply.
use_when: The adversary moves one edge and closed balls have the pairwise intersection property of Helly families.
kind: local-to-global
field: Graph pursuit
status: proved
checked: CHECKED by Codex by induction including the last move
source: https://hexagonmath.org/2612.06933v1 §3, Helly graph theorem
found: 2026-12-26
---

## Statement

PROVED. In a finite connected undirected graph where every pairwise intersecting family of closed graph balls has a common vertex, a pursuer at \(c\) catches a visible opponent at \(r\) within \(k\ge1\) moves if \(B(r,k-1)\subseteq B(c,k)\). Pursuer moves first, each player may wait or traverse one edge, and coincidence wins immediately. From a center this gives at most the radius for a nonsingleton graph.

## Why it works

CHECKED. At \(k=1\) move to \(r\). Otherwise intersect \(B(c,1)\) with all \(B(y,k-1)\) for \(y\in B(r,k-1)\). The latter share \(r\). A first step of a shortest path from \(c\) to \(y\) (wait if equal) witnesses each remaining pair. A common point \(c'\) is legal. Every reply \(r'\) satisfies \(B(r',k-2)\subseteq B(r,k-1)\subseteq B(c',k-1)\). This orders the quantifiers correctly, choosing the move before the reply.

## Limits

ARGUED. The pairwise tests alone fail on a four-cycle. All four unit balls intersect pairwise with empty total intersection. The argument bounds pursuit time, with no need for the paper's census or its formalization, neither of which I replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use identified. Simultaneous feasibility for graph distances supplies no control of a Gibbs weight.
- Sharp damage conjecture for cop-win graphs (2026-12-26) — PROVED for this class using at most one newly damaged vertex per nonfinal round. Extending the invariant without Helly remains open here.
