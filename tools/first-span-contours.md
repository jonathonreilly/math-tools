---
name: Bounding all height contours at the first large span
does: Turn an exclusion on repeated directed color changes into a recurrent height on every long grid interval.
use_when: A planar three-coloring admits a height lift but no height is known to recur.
kind: rigidity
field: Geometric Ramsey theory
status: proved
checked: CHECKED by Codex by deriving the span contradiction and counting signed enclosures.
source: https://arxiv.org/pdf/2612.41061v1 — §3.1, Lemmas 8–11, pp. 7–10
found: 2026-12-26
---

## Statement

PROVED inside the grid argument. CHECKED sufficient form. Color $\mathbb Z^2$ by residues modulo three. Give each oriented unit edge the lifted increment in $\{-1,0,1\}$. Assume zero circulation on every unit square. Fix an integer $a\ge1$. Forbid two vertical unit edges with the same ordered pair of distinct colors read upward, whose columns are $a$ apart and whose lower heights in the plane differ by at most $a$. Impose the rotated condition on horizontal edges. Then the integer lift $H$ has a level $K$ met on every horizontal and vertical grid interval of length $a+1$.

The paper obtains zero circulation from vanishing sums over every $d$ by 1 and 1 by $d$ rectangle, $d=b-a$, plus a patch of zero unit circulations of size at least $d$ by $d-1$. Subtract neighboring sums to obtain double periodicity and fill the last omitted row by a zero sum. For $d=1$ no patch is needed.

## Why it works

Integrate the increments. In a three-color square the repeated color must lie on a diagonal, since adjacency would give circulation $\pm3$. Its two heights agree. Draw that diagonal, arbitrary in two-color squares, and extend affinely. Half-integer contours are nonbranching polygonal paths. Orient with greater heights to the left and follow the successive square centers.

CHECKED. When the difference of extreme center coordinates first reaches $a+1$ along one axis, the other span is still at most $a$. Between the extreme centers the path crossed two parallel grid lines $a$ apart in the same direction. The crossed edges have the same ordered height pair, forbidden. Thus each contour fits in a box of side $a+1$, is finite and closes. Subtract from each vertex height the signed count of enclosing polygons, positive when the higher side is inside. This integer is constant across every edge. Every connected string of vertices avoiding that constant lies strictly inside one outermost polygon, so has span less than $a+1$.

## Limits

The plane removes periods of the lift. On a torus one must also check the two winding numbers. The paper uses a weaker recurrence length $2a$, sufficient for its application. The separate long-side case uses periodic missing colors.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. A non-Abelian holonomy is not an additive height. Even a flat connection on a torus can have nontrivial winding.
