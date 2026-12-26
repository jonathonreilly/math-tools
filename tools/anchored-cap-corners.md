---
name: Anchored cap relaxation and parametric vertex exclusion
does: Turn one missed spherical cap into a finite disjunction of linear constraints on all caps meeting it.
use_when: A failed piercing layout gives a witness whose center ranges over a curved set.
kind: computation-to-proof
field: Discrete geometry
status: proved
checked: CHECKED by Codex by deriving the corner inequality and the one-parameter vertex test
source: https://doi.org/10.5281/zenodo.25657753 archive proof.md §§4–5 equations (5)–(9)
found: 2026-12-26
---

## Statement

**PROVED.** On the unit two-sphere suppose trial unit sites positively span \(\mathbb R^3\) and miss a closed red cap of center \(m\). Enlarge it concentrically until first contact with site \(P\). Then \(\rho=m\cdot P=\max_i m\cdot P_i>0\), enlarged radius \(c=\arccos\rho<\pi/2\). Let \(X=m/\rho\) belong to the convex hull of finitely many corners \(X_i\) on this face \(P\cdot X_i=1\). For every blue cap of center \(n\) and radius \(0<b<\pi/2\) meeting the red cap, set \(s=\cot b,\ Y=n/\sin b\). At least one corner obeys
\[
 -X_i\cdot Y\le\|X_i-P\|-s,\qquad \|Y\|^2=1+s^2.
\]
The corner can vary with the blue cap. A proposed blue layout must work for all the alternatives.

## Why it works

**CHECKED.** Intersecting caps give \(m\cdot n\ge\cos(c+b)\). Divide by \(\rho\sin b\) and use \(\tan c=\|X-P\|\). The resulting upper bound \(X\cdot Y+\|X-P\|\) for \(s\) is convex in \(X\). The anchor is what permits convexity. A separately affine parametrization on a box supplies the corners by interpolation.

For each alternative add the weak miss constraints \(v\cdot Y\le\|v\|s\) for the common site rays and any further necessary linear rows. Given a closed bounded \(s\)-interval and bounded feasible fibers, enumerate nonsingular triples of tight rows. Solve \(Y=(F+sG)/H,\ H>0\), clip the interval by all rows and test \(\|F+sG\|^2-H^2(1+s^2)<0\) at endpoints and any interior concave maximum. A norm maximizer has spanning tight normals since otherwise a small move in one of two opposite directions increases the norm. Keep singleton intervals.

## Limits

Zero radii and hemispheres need separate cases. Round norm upper bounds outward for \(s\ge0\). **CITED** the paper's full covering tables and Lean audit. I checked the reduction by hand and did not replay their tables or code.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** A failed finite boundary layout would need to impose a common geometric constraint on every other boundary state. No analogue of cross-intersection is available.
- Hadwiger–Debrunner piercing bounds (2026-12-26) — **ARGUED, open.** Test whether a missed body admits contact normalization with a convex support penalty before subdividing parameters.
