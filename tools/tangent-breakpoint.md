---
name: Tangency as the matching breakpoint
does: Reduce a planar quadrilateral inequality with a shortest-pairing term to degeneracies and one tangential quadrilateral.
use_when: A convex objective is spoiled by the minimum of the two opposite-side sums.
kind: comparison
field: Euclidean geometry
status: proved
checked: CHECKED by hand the dimension, change of slope and interpolation. Remaining trigonometric estimates not checked.
source: https://hexagonmath.org/2612.09457v1 Prop 2.3 pp. 3–4
found: 2026-12-29
---

## Statement

PROVED in the Steiner application. CHECKED general form. Fix cyclic unit side directions \(v_1,\ldots,v_4\) of a strictly convex planar quadrilateral and perimeter \(P>0\). Anchor the first vertex. Let \(B\) be continuous and convex in the vertices and \(M\) the minimum total Euclidean length of a perfect matching of the four vertices. For any real \(\kappa\), to bound \(B+\kappa M\) above by a constant it suffices to check the two extreme nonnegative length vectors with these directions and perimeter, and the quadrilateral circumscribed around a circle with the same directions and perimeter.

## Why it works

CHECKED. The positive lengths satisfy \(\sum l_i v_i=0,\ \sum l_i=P\). The three rows are independent because distinct points of a circle cannot all lie on a line. Thus the closed feasible set is a segment. Opposite diagonals meet, so their sum dominates either side pairing. The difference of the side sums has nonzero slope, since an affine functional taking alternating values on the directions would separate the two intersecting chords. Tangents to a circle with the prescribed normals give positive lengths and equal opposite sums, so this is the unique break. The objective is convex on either piece. PROVED in §3, for a sum of three-terminal Steiner lengths the remaining corner bounds can exchange a discrete Laplacian \(2U_i-U_{i-1}-U_{i+1}\) at zero total cost.

## Limits

Preserve cyclic orientation and the fixed perimeter. The argument handles neither nonconvex lists nor several dimensions of feasible lengths without further reductions. Equality away from the breakpoint requires an additional strictness argument.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use seen. The Wilson defect has no identified one-dimensional length polytope or pair of affine matching costs.
