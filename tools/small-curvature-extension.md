---
name: Filling a cubical boundary with small curvature
does: Extends SU(2) boundary links through a three- or four-cube at the same order of maximum plaquette chord.
use_when: A coarse field must fit a fine plaquette restriction with exactly specified boundary transports.
kind: construction
field: Lattice gauge theory
status: proved
checked: Codex derived the discrete supremum bound by hand. No Lean run.
source: astra63-polyakov.md §15, Theorem 37. Adaptation of the cut and paste in Goldstein and Guevara https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov §6.2 using a separate SU(2) boundary gauge argument.
found: 2026-12-28
---

## Statement

Fix $M_0<\infty$. On the cubical boundary of $[0,l]^k$, $k=3,4$, use SU(2) links, reverse links inverse, and assume $|1-U_p|\le M/l^2$ on every boundary unit square in quaternion norm, $0\le M\le M_0$. For $l$ sufficiently large in terms of $M_0$, there is an extension agreeing on every boundary link with $|1-U_p|\le C(M_0) M/l^2$ throughout.

## Why it works

Gauge the bottom by coordinate paths and transport up the sides. A strip has at most $O(l)$ squares, so the new link chords are $O(M/l)$. Gauge the top separately. On its rim the transition has the same edge bound. Its image in the three-sphere avoids a ball of radius bounded below, since an $s$-net costs $O(s^{-(k-2)})$ points. Extend in stereographic coordinates with bounded Lipschitz loss. In the resulting common gauge pull links inward along a rounded radial projection on the outer half, then taper their logs. The derivative of the taper costs $O(1/l)$ and the product error is quadratic in the link chords. Undo the gauge on the wall.

## Limits

Bounded $M_0$ is essential to this argument. With a circle target the transition on a one-dimensional rim can wind. A classical extension gives no comparison of fluctuation determinants.

## Tried on

- Four-dimensional twisted SU(2) (2026-12-28). Worked in astra63-polyakov.md (94). Refining arbitrary coarse links costs at most a constant times the coarse action. The same two-cell and bulk bounds together fail for U(1) by a sphere carrying one unit of flux.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
