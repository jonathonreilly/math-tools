---
name: Changing a surrounding game by pendant leaves
does: Recover the closed-neighborhood cop number as an open-neighborhood cop number with an explicit degree threshold.
use_when: Low core degrees make a local terminal position too cheap and the class allows leaves.
kind: comparison
field: Combinatorial games
status: proved
checked: CHECKED by Codex by coupling both games, including projection onto occupied vertices
source: https://hexagonmath.org/2612.06934v2 §3, leaf equivalence and following remark
found: 2026-12-26
---

## Statement

PROVED. Let \(H\) be finite, simple and nonempty. Add \(t\ge0\) private leaves at each vertex to get \(G\). Cops choose vertices (sharing allowed), then the robber chooses an unoccupied vertex. Cops move simultaneously, then the robber must avoid occupied vertices. Each move is along at most one edge. No legal initial choice or reply loses. Check coverage after placement and each move. Winning requires covering all of the robber's open neighbors (number \(s\)) or the closed neighborhood (number \(c\)). Then \(s(G)\le c(H)\) with at most one extra round. If \(k<\delta(H)+t\), an open win on \(G\) by \(k\) implies a closed win on \(H\). Thus \(s(G)=c(H)\) when \(t\ge c(H)-\delta(H)\).

## Why it works

CHECKED. Collapse leaves to their parents. Keep the closed strategy on the core against the projected robber. A reply that projects to a cop is a surrounded leaf. At closed coverage on the core any escape is to such a leaf. Conversely, project the open strategy's cops, lifting each legal core robber reply unchanged. It avoids actual cops because it avoids all projections. Degree prevents open coverage on the core, so if closed coverage never occurs this constructs infinite evasion upstairs. Apply the implication with \(k=c(H)-1\).

## Limits

CITED. The paper credits earlier leaf formulas to Jungeblut, Schneider and Ueckerdt. The round comparison and core reduction are the useful package. The strict degree inequality matters for the reverse simulation. I did not replay the reported Lean code.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use identified for the Wilson action.
- Planar surrounding number, six versus seven (2026-12-26) — PROVED reduction. Arbitrarily many leaves preserve planarity. One leaf per vertex on an icosahedron forces at least six since five cannot cover a closed core neighborhood. This leaves the seven case open.
