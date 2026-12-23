---
name: Two-hop packing across long circuit wires
does: Route all earlier-to-later occurrences with two slot uses each and a logarithmic overhead per level.
use_when: A sparse layered dependency graph has long edges and whole arrays must move together.
kind: construction
field: Circuit complexity
status: proved
checked: Codex checked causal order, bundle count and the per-occurrence accounting. No protocol or security audit.
source: https://hexagonmath.org/2612.05776v1 §7 Packed evaluation with long wires, routing wire occurrences
found: 2026-12-22
---

## Statement

PROVED as a routing subroutine. Take $m\ge2$ ordered time levels, $W$ directed occurrences from strictly earlier to later levels, repeated uses counted separately, and arrays of $N\ge1$ slots. With auxiliary routing nodes and arbitrary local permutation and copying, one can schedule at most $2m-1$ nodes and send at most
$$2W/N+m\lceil\log_2 m\rceil$$
arrays, each occurrence traversing exactly two links. For $G$ binary gates of depth $D$ and $O$ output ports, use $m=D+2$ and $W\le2G+O$ excluding local constants.

## Why it works

Use the first $m$ leaves of a complete ordered binary tree of height $\lceil\log_2m\rceil$, trim empty subtrees and suppress unary nodes. Visit an internal node after its left subtree and before its right subtree. Route an occurrence through its lowest common ancestor. This ancestor lies strictly between the times. Pack all slots with the same sending and receiving nodes together. Each nonempty bundle consists of one leaf and one ancestor, in the direction fixed by which child contains the leaf. CHECKED at most $m\lceil\log_2 m\rceil$ bundles each lose less than one array to rounding.

## Limits

The estimate counts array transfers. Local permutations, workspace, security, and implementation of communication remain separate costs. A high-fanout value must be copied per use. The larger protocol is conditional on cryptographic assumptions.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no estimate on Wilson weights. This could reduce the scheduling cost of a finite certificate with widely separated levels, without changing its mathematical strength.
