---
name: Trading one boundary point for a half-open strip
does: Build rational polygons with fixed interior count and tune their boundary count one unit at a time.
use_when: A horizontal base supports an integral row-width subtraction at every dilation.
kind: construction
field: Ehrhart theory
status: proved
checked: Codex by hand, matrix images, independent column sum and strip subtraction
source: https://arxiv.org/pdf/2612.40751v1, Thm. 2.1, Figs. 1–3, Lemma 3.3 and Thm. 3.1, pp. 3–6
found: 2026-12-26
---

## Statement

PROVED. For integers i≥2, r≥3 put m=r(i−1), v_k=(−(k+2)/(k−2),−1/(k−2)). The convex hull of (−5,−1), (m+1,−1), (m+1,−(r−1)/r), (1,1/r), v_r has i interior and m+8 boundary lattice points and polynomial lattice count under positive integral dilation.

More generally take a convex rational polygon with polynomial lattice count, positive interior count, b≥3 boundary lattice points and, after lattice translation, leftmost bottom point (0,0) with horizontal base length b−2. At each 0≤y<1 raise its left x endpoint by 1−y and leave all else. The resulting polygon has the same interior count, b−1 boundary points and base length b−3. Thus starting high enough realizes every b≥2 at fixed i≥2. CITED. The paper uses a different construction for b=1.

## Why it works

CHECKED. For the seed at x≤1 start with the trapezoid (−5,−1),(1,−1),(1,0),(−1,0) minus [(−1,0),0). Fan from zero to the side through v_r,v_{r+2}. Keep the piece up to v_r. Map the triangle between those rays by the matrix with rows (−r−1,(r+2)²),(−1,r+3), excluding both radial edges. Map the last triangle by rows (−1,4),(0,−1), excluding [0,(−1,0)]. Both determinants are one. The first fixes v_r, both send v_{r+2} to (1,1/r), and the second sends (−1,0) to (1,0). The left count is 4t²+4t+1 by Pick and deletion of t points.

CHECKED alternate count. At dilation t the right columns x=t+j for 1≤j≤tm contribute t+1+floor((t(i−1)−j)/m) each. Group into t runs of length m, using Σ_{j=1}^m floor((A−j)/m)=A−m for integral A. This gives (i−1+m/2)t²+mt/2. Adding the left count confirms the seed.

CHECKED. The new left graph adds the convex function max(1−y,0). Width suffices by convexity from the unit base segment to a point at height one. The half-open deleted row at height j in dilation t has exactly t−j lattice points for 0≤j<t. Thus subtract t(t+1)/2. The linear and quadratic coefficients both drop by ½.

CHECKED by [exact finite tests](../work/2026-12-25/b10/examples.py) with results. Half-plane enumeration independently recovered both counts for the seeds at i=2 through 6, r=3 through 8 and dilation 1 through 8, including the coincident vertex at r=3.

## Limits

A zero-length base at b=2 ends iteration. The external b=1 construction was not checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. The count uses a translation-invariant discrete measure. Wilson plaquette densities break piecewise translation invariance. Untested.
