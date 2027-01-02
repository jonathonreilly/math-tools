---
name: Compression of temporal exploration by omitted edges
does: Find an earliest exploration by reducing long chains to timed transitions after guessing the unused chain edges.
use_when: Only a few vertices branch and waiting preserves the feasibility of every later departure.
kind: construction
field: Temporal graph algorithms
status: proved
checked: Codex checked the reversal deletion argument, final vertex condition and requirement count.
source: https://arxiv.org/pdf/2612.37535v1 §3, pp. 5–10, Definitions 7–9, Lemmas 12–20 and Theorem 21
found: 2026-12-31
---

## Statement

PROVED. A finite connected simple undirected graph has edges available at specified integer times in $[0,T)$, unit traversal time, unrestricted waiting and a fixed source $s$. Stop upon first visiting all vertices. Let $B$ consist of $s$ and vertices of degree different from two, $b=|B|$. A chain runs between members of $B$ through degree-two interiors, with no repeated edge, and may close. Let $\beta$ count chains with nonempty interior.

Enumerate omitted sets $P$ of edges of those $\beta$ chains with $G-P$ connected. Mark $B_P=B\cup$ endpoints of $P$. For some such $P$ an earliest exploration, if one exists, is a concatenation of whole oriented chains of $G-P$ between marks. Require visits to all marks and traversal of each chain with interior, at most $b+4\beta$ requirements in all.

## Why it works

CHECKED. Break ties by fewest traversals. At a vertex of used degree two, an immediate reversal can be replaced by waiting because use of its other edge separately visits it. Outside the marks both incident edges are used for the true omission pattern, and the last new vertex must be marked since one incident edge would be unused otherwise. Two cuts in one chain would isolate its middle. Thus there are at most $2\beta$ new marks and $2\beta$ surviving chains with interior.

PROVED algorithm. For each pattern track current mark and satisfied subset. From each available first departure, take each next chain edge as early as possible. Waiting ensures dominance. Add the endpoint and chain requirement, disallow completion ending at an already visited mark, and minimize over patterns. A single-vertex graph needs zero moves.

## Limits

Enumeration can be large. No guarantee for mandatory motion or time-dependent waiting penalties. I did not check the paper's full complexity bounds.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, failed on the four-dimensional torus. All vertices branch, so compression is empty.
