---
name: Refining nested cuts by active components
does: Turns a three-point separation certificate into an L¹ lower bound without increasing the path length bound.
use_when: Shortcuts in a layered metric make a naive threshold cut identify distant points.
kind: local-to-global
field: Metric embeddings
status: proved
checked: Codex checked the same-column comparison, the chord obstruction and the robustness estimate by hand. The full random chart construction was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Planar-Graph-Metrics-Embed-into-L1-with-Constant-Distortion-September-23-2026/paper.pdf §§2–3, component refinement, §6, separating tip, §9, final map
found: 2026-12-26
---

## Statement

**PROVED** in the planar column model. Use finitely many real vertical lines in cyclic order. Travel costs height variation on a line, with free switches between two lines at specified heights. Take finitely many linked pairs with nonempty compact sets of switch heights. No two links have four alternating endpoints. A link between non-neighbours has a single switch at its tip and neither endpoint admits a switch higher up. Use the induced path pseudometric $d$ on a connected model.

Give each point $v$ a measurable set $A_v$ of labels on a common measure space. Sets agree at switches, increase by inclusion up each column and on one column satisfy $\mu(A_v\triangle A_w)\le |h_v-h_w|$. Use actual nested representatives. For a label join columns whenever that label is present at a switch between them. Map an active point to the unit vector indexed by its component of columns and an inactive point to zero. Subtract the vector at a basepoint label by label. This gives an $L^1$ map with distance $D$ satisfying
\[
 \mu(A_v\triangle A_w)\le D(v,w)\le d(v,w).
\]
If the columns of $v,w$ lie strictly on opposite arcs cut out by a non-neighbour link with tip $u$, then also
\[
 D(v,w)\ge 2\mu((A_v\cap A_w)\setminus A_u).
\]

## Why it works

One can test a link at its highest switch by nesting. Two active points in a column have identical vectors. On a vertical segment the cost is exactly the original symmetric difference, and switching costs zero. This proves integrability after subtraction and the upper bound. If the tip is off, every switch at either endpoint is off. An active path between the arcs would have to cross the link. Thus two active labels cost two units there, even when an ordinary cut sees no difference.

**CHECKED** stability. Changing the three sets by symmetric differences of masses $e_v,e_w,e_u$ reduces the certified label mass by at most their sum. No control over the other sets is needed provided the final system still satisfies the assumptions. This is why refinement can wait until the last scale.

## Limits

Removing just one switch is insufficient if higher switches at its endpoints remain. With crossings, the metric comparison survives but the barrier can fail. Constructing nested sets of useful mass is a separate task.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a direct transfer.** Two separated paths in a section can reconnect in the other directions. An explicit bypass already kills the tip certificate. I see no four-dimensional separator of this type.
- Excluded-minor flow versus cut bounds (2026-12-26) — **ARGUED, open.** Look for a bounded set of tips certifying a separating adhesion in a graph decomposition. The test is whether all bypasses hit that set and the total later movement stays small.

