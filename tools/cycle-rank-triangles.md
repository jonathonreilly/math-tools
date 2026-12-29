---
name: Sharp triangle budget from cycle rank
does: Bound the number of triangles in a possibly disconnected graph from its cycle rank alone.
use_when: A search keeps surplus edges per component and needs to prune possible triple counts.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED by Codex by deletion at cut vertices and a matching clique construction.
source: https://github.com/ksoliton/zf4-zero-forcing/blob/9dcf6fe82ec9780b090a4b61871916fe371cc34e/paper/paper_en.pdf §5.1, Lemma 5.1, pp. 12–13
found: 2026-12-28
---

## Statement

PROVED. For a finite simple graph with $e$ edges, $s$ vertices and $c$ components set $\nu=e-s+c=\binom z2+b$ with $z\ge1$ and $0\le b<z$. Its number of triangles is at most
\[
 T(\nu)=\nu+\binom z3+\binom b2.
\]
CHECKED sharpness by taking $K_{z+1}$ and one new vertex joined to $b+1$ clique vertices. This adds $b$ to cycle rank and $\binom{b+1}2$ triangles.

## Why it works

Ignore isolates. Delete a minimum-degree vertex of degree $d$, splitting its component into $h$ pieces with $d_i\ge1$ neighbors apiece. The rank drops by $a=d-h$, while triangles lost are at most $\sum_i\binom{d_i}2\le\binom{a+1}2$ by concentrating excess neighbors in one piece. A leaf costs nothing. For $d\ge2$ its component has $s'\ge d+1$ vertices and rank at least $(d-2)s'/2+1\ge\binom d2$, so $a\le z-1$.
 
CHECKED $T(\nu)-T(\nu-a)-\binom{a+1}2$ equals $a(b-a)$ for $a\le b$ and $(a-b)(z-1-a)$ otherwise, since the new remainder then equals $z-1+b-a$. Both are nonnegative. Induct on vertices.

## Limits

Requires simplicity. Forest attachments cost zero, so the estimate does not control the order. The source uses it on the graph of successful pairs to bound supported triples. No classification search or source Lean code was replayed.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. A hypergraph of interacting plaquettes need not have its activities controlled by graph triangles.
- Extremal zero forcing (2026-12-28) — PROVED the inequality supplies an upper envelope for branch screening. Open for higher complement degrees where cliques of greater order also matter.
