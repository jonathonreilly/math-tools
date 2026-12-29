---
name: A period-two line cover of four-dimensional plaquettes
does: Selects a forest of straight lattice lines meeting every elementary square in exactly one edge.
use_when: An axial gauge would remove different numbers of variables on different plaquettes.
kind: construction
field: Lattice gauge theory
status: proved
checked: Codex · Lean 4.33.1 kernel checked direction consistency and one edge per square in work/LocalChecks.lean using propext. No infinite-volume gauge theorem checked.
source: https://github.com/zainkhan20078-spec/yang-mills-mass-gap-attempt/blob/1d284b2a4f3fb6a4ffd0407a2b10fc3101ee3d98/Zain-Khan-Yang-Mills-paper.pdf §3 Lemma 3.4 and Theorem 3.5, pp. 4–5
found: 2026-12-26
---

## Statement

**PROVED.** On $\mathbb Z^4$ encode a vertex by the parity word $x_0x_1x_2x_3$ in binary with $x_0$ most significant. The table below, in integer order starting at zero, selects a positive coordinate direction numbered from zero.
\[
 (0,1,3,3,\ 2,1,2,0,\ 0,2,1,2,\ 3,3,1,0).
\]
Select the outgoing edge in that direction. The selected edges are disjoint doubly infinite lines through all vertices. Every coordinate unit plaquette contains exactly one selected edge.

## Why it works

**CHECKED.** Write $d(x)$ for the table and $f_i$ for flipping bit $i$. The kernel checked $d(f_{d(x)}x)=d(x)$ and that exactly one of $d(x)=i,d(x)=j,d(f_jx)=i,d(f_ix)=j$ holds for every word and $i<j$. Hence each selected direction persists on the whole line and no other line enters. Fixing selected links on a finite open subgraph by gauge transformations leaves each remaining link in at most six faces, each with at most two other free links.

## Limits

On even periodic boxes the local cover survives but each line closes. Setting every selected link to the identity would erase a holonomy. Odd periods need a different pattern.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED, failed for naive torus gauge.** A single nonidentity ordered product around a selected line obstructs it. Keeping one seam per line restores variables and calls for a separate seam estimate. The count alone gives no nonabelian gain.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Counted the legs in a mixed face derivative on the period-two cover. Outcome: FAILED directly, §2. One input on each square leaves six staples in the first derivative. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
