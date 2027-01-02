---
name: Peeling paired entries from a diagonal grid
does: Certify that a proposed acyclic degree-two cover lacks enough paired boundary entrances.
use_when: A thin-board problem compresses to forced boundary chains with defects allowed only at corners.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED by Codex · traced the boundary degrees, including the small square and inward recursion
source: https://hexagonmath.org/2612.09597v1 · §2, second extra column, square ring lemma
found: 2026-12-29
---

## Statement

PROVED. For integer \(h\ge1\) take odd-coordinate-sum lattice points in \([0,2h]^2\) with unit diagonal edges. Choose an acyclic subset of edges making every vertex degree two when external incidences are counted. External incidences come only in pairs at corners, at most one pair per corner. The pair at the origin uses \((0,1),(1,0)\), with reflected choices elsewhere. At least \(\lceil h/2\rceil\) pairs are necessary.

## Why it works

CHECKED. For \(h=1,2\) zero entries force a cycle. For \(h\ge3\), if every entering pair joined its two vertices, removing those isolated pairs leaves a nonempty graph of degree two. Thus one entering pair omits its joining edge. At the origin the next vertices \((1,2),(2,1)\) already use edges to \((0,3),(3,0)\). With no entry, or with an entry and no joining edge, the corner consumes both remaining degrees. Otherwise these vertices can join one another or both continue inward. The rest of this layer is saturated by the boundary. The inner square \([2,2h-2]^2\) inherits paired entries and loses at least one pair. Induct.

## Limits

Unpaired entrances or internal cycles break the recursion. With four corners this rules out \(h>8\). The paper must separately embed the grid and build optimal paths. I did not verify its exceptional word lists.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No Wilson application. Flux constraints alone do not force a degree-two forest with paired exits.
