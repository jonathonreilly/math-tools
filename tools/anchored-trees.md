---
name: Pairwise gluing of anchored tree choices
does: Decide global interval compatibility of binary tree extensions by pair tests and a 2-SAT instance.
use_when: Every candidate touches a common tree and requirements are pairwise predicates on path lengths.
kind: local-to-global
field: Graph realization
status: proved
checked: Codex checked the intersection induction and gave a parity proof of uniqueness for width one.
source: https://arxiv.org/pdf/2612.41155v1 §§3, 5–6, Lemmas 3.3, 5.4 and 6.1–6.3, pp. 7, 21, 24–26
found: 2026-12-26
---

## Statement

PROVED. In one finite labeled undirected graph prescribe allowed distances for each vertex pair. A compatible configuration is a tree satisfying the pair constraints on its own vertices. Fix a compatible base $Y$. For each of $t$ groups choose one of two compatible trees on the group's vertex set, each meeting $Y$ in at least one vertex. Distinct groups may overlap. For chosen $Y_i$, the union is compatible iff $Y\cup Y_i\cup Y_j$ is compatible for all $1\le i\le j\le t$. Reject a single choice by a unit clause and each bad pair by a binary clause. With fixed group vertex sets the union covers exactly the intended labels if their union with the base does.

PROVED (width-one source of binary choices). For common unweighted labeled vertices and positive integer intervals of width at most one, suppose two nonempty families of compatible trees contain edge $uv$. In the first family $v$ is always a leaf, in the second $u$ is always a leaf. Each family then consists of just one tree.

## Why it works

CHECKED. Two trees sharing a vertex have a tree union exactly when their intersection including isolated shared vertices is connected, by uniqueness of paths or edge counting. Attach $Y_j$ last. Its intersections with $Y\cup Y_i$ are connected and all contain $Y\cap Y_j$, hence their union is connected. Each pair of vertices lies in a tested subtree, so its unique distance is preserved.

CHECKED alternative. If distances from $u$ coincide in two compatible trees, the parity of every pair distance coincides by bipartiteness. Each interval permits only one value of that parity, so the edge sets coincide. Otherwise two trees with $v$ a leaf give distances $d,d+1$ from $u$ to some $z\ne u,v$. The second gives $d+2$ from $v$ to $z$. A tree with $u$ a leaf has distance at most $d$ from $v$ to $z$, impossible. Exchange the roles for the other family.

## Limits

The gluing test itself needs no width bound. Without a common base, three individually compatible edges can close a cycle invisible to two-edge tests. In the paper maximal cliques of possible edges force stars and the extension procedure preserves the leaf conditions. I did not verify every invariant or the running-time polynomial of that search.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A lattice with holonomy constraints contains cycles. The first plaquette with a freely chosen last edge defeats the unique-path argument.
