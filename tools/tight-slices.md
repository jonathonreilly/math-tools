---
name: Tight slice weights for rectangles
does: Cover every horizontal slice while keeping point load at most two and multicoloring the weighted copies.
use_when: One coordinate admits ordered witnesses and edges unseen at the witnesses still have corner incidences.
kind: local-to-global
field: Geometric graph theory
status: proved
checked: Codex checked the fixed point, nearest marks and induced edge count.
source: https://hexagonmath.org/2612.07575v1 §3.1 through the rate coloring lemma, finite version in Appendix A
found: 2026-12-28
---

## Statement

PROVED — For every finite nonempty family of nonempty closed bounded axis-parallel rectangles $R=X_R\times Y_R$ in the plane there are rational weights $x_R\in[0,1]$ such that
$$\sum_{S:S\cap(X_R\times\{y\})\ne\varnothing}x_S\ge1\quad(y\in Y_R),$$
with equality at a mark $y_R$ for every $R$ of positive weight. Any such weights have depth at most two (sum at a point). If $D$ is a positive common denominator then the intersection graph of $Dx_R$ copies per rectangle admits $6D-1$ colors.

## Why it works

PROVED — Set each coordinate to the maximum of zero and all slice deficits omitting itself. There are finitely many incidence patterns. CITED — Brouwer supplies a fixed point. Freezing its maximizing branches leaves a nonempty rational polytope, hence rational weights.

CHECKED — At a point split covering rectangles by mark above or below. The nearest mark on each side meets the entire group. In any induced subgraph on $m$ copies, mark contacts cost at most $(D-1)m$ edges. Without a mark contact neither vertical interval contains the other, giving at least two corner incidences per edge with multiplicities. Neighbors at a corner must have marks on the side opposite the owner's mark, else the nearer mark touches both. The nearest neighbor mark bounds that count by $D$. Thus at most $2Dm$ further edges remain. Delete a vertex of degree at most $6D-2$ repeatedly and color in reverse order.

## Limits

The rational fixed point does not supply a polynomial bound on $D$. The full coloring result also uses scheduling or dyadic promotion and charging. I did not check all promotion cases.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A cover of spatial slices gives no signed control of the residual free energy. Untested.
- Rectangle coloring — This is the fractional step. In higher dimensions first check whether edges missing both marks still yield corner incidences. Crossed footprints in two transverse axes defeat that inference.
