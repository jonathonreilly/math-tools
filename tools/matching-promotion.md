---
name: Maximum matching by reachability with one inner vertex omitted
does: Test maximal cardinality with linear extra bits and a partner oracle in a general graph.
use_when: Blossom storage is expensive and repeated adjacency scans are affordable.
kind: computation-to-proof
field: Graph algorithms
status: proved
checked: Codex checked the first-entry argument and the frozen-label invariant
source: https://hexagonmath.org/2612.08389v1 §§3–5, Lemmas 4–6 and Algorithms 1–3, pp. 4–8
found: 2026-12-26
---

## Statement

PROVED. Given a simple undirected $n$-vertex graph with read-only constant-time adjacency and a consistent unit-cost oracle for partners in a matching $M$ (or free), decide whether $M$ has maximum cardinality in $O(n^5)$ time and $O(n)$ additional bits. An augmenting path, when present, can be streamed using $O(n^7)$ time and the same auxiliary space.

## Why it works

Start outer set $O$ at the free set $F$, inner $I$ empty. From $O$ grow across any edge to unvisited $y$, adding $y$ to $I$ and its mate to $O$. When stuck, for each $a\in I$ test reachability of its mate from $F$ on $O$, allowing ordinary outer edges and arcs $x\to M(y)$ for neighbors $y\in I\setminus\{a\}$ of $x$. Promote a successful $a$ to outer and resume. At termination accept iff each component of $G[O]$ has at most one free vertex.

CHECKED. Every outer vertex stays reachable with all inner shortcuts. A removed shortcut is replaced by two outer edges. In an accepting component, start at a free vertex or take its first entry on a reaching path. Any second inner mate could be reached without its own shortcut, contradicting termination. Each component therefore has exactly one free vertex or inner mate. Removing $I$ leaves at least $|F|+|I|$ odd components. Conversely a tight Tutte–Berge set for a maximum matching (CITED) has one exceptional vertex per odd component. Growth stays in these components and an inner member of the tight set cannot be promoted since its shortcut is the only entrance to its mate's component.

PROVED. Retain just two free vertices giving a negative test. Until adjacent, choose a neighbor of the current end whose deletion together with that end leaves a negative test, then advance to the neighbor's mate. To compress the oracle, store partner block labels. Recompute deterministic perfect matchings between reciprocal label classes, using internal edges within a single block. Freeze old labels during a path update. The new labeling need preserve only covered vertices and the partner blocks.

## Limits

Reachability paths need not alternate. The test is a decision oracle. Recursive oracle time multiplies with depth. The detailed iterated-logarithm constants were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The recomputed representative can change a weighted matching sum, so it cannot substitute in a partition function.
