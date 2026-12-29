---
name: Realizing edge deletion by isolated disk faces
does: Encode a graph matching game as a surface chord game with no extra playable faces.
use_when: An embedding must expose exactly one allowed pair per face while sharing live endpoints.
kind: construction
field: Topological graph theory
status: proved
checked: Codex traced the face permutation and checked the invariant after splitting.
source: https://hexagonmath.org/2612.06815v1 §2 ribbon-graph theorem
found: 2026-12-26
---

## Statement

PROVED. Start with a finite simple undirected graph without isolated vertices, componentwise. In the graph game a move picks an edge and deletes both endpoints. In the surface game a move joins two boundary occurrences in a disk by a chord, spending one life per end and creating one new shared one-life spot on the chord. Initial degree plus lives must be at most $k=\max(3,\Delta+1)$. There is an orientable cellular map with $|V|+2|E|$ vertices and $4|E|$ edges bisimulating the graph game, hence preserving normal nimbers and misère outcomes. For a connected input, $2g\le |E|-|V|+1$.

## Why it works

Choose cyclic successors $s$ on outgoing arcs and reversal $a\mapsto\bar a$. At each original one-life vertex put a spoke dart $O_a$ per outgoing arc in successor order. At a dead splitter per arc put the cyclic triple $(W_a,I_a,B_a)$. Pair $O_a$ with $I_a$ and $W_a$ with $B_{s(\bar a)}$.
CHECKED. Pairing then taking the previous dart carries $O_a\to W_a\to I_{s(\bar a)}\to O_{\bar a}$. Every edge thus has a six-dart disk with exactly the two original endpoints. The $B$ darts circulate separately through dead vertices, giving at least one more disk, hence the Euler bound. Playing an edge exhausts both endpoints globally and leaves just the fresh spot in each daughter. Neither daughter can ever move. Other live faces are precisely the remaining edges.

## Limits

This uses variable capacity and a prebuilt embedded position. It does not supply a reduction to the usual blank-board game at capacity three. Bisimulation ignores duplicate options. The external hardness result and reported Lean artifacts were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no spectral use seen. The construction controls legal incidences, with no weights or continuum parameter.
