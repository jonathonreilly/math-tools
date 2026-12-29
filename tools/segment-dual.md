---
name: Certifying affine moment inequalities on a whole parameter interval
does: Combines endpoint dual witnesses with a uniform price for the residual between them.
use_when: The constraints depend affinely on a coupling once a tangent or quadrature enclosure is frozen.
kind: computation-to-proof
field: Semidefinite bounds for spin systems
status: proved
checked: Codex derived the quadratic residual extrema and checked an endpoint-only failure by hand.
source: https://doi.org/10.5281/zenodo.25647056 §§5.1, 5.4, Lemmas 11–13, pp. 16, 19–20.
found: 2026-12-26
---

## Statement

PROVED. Let \(-1\le t\le1,\ y_0=1,\ |y_i|\le1\) for finitely many real moments. Suppose a lower objective is \(F_t(y)-l(t)\), with constraints \(A_j(t,y)\succeq0,\ g_i(t,y)\ge0,\ h_i(t,y)=0\). All rows and \(F\) are separately affine in \(t,y\), \(l\) affine in \(t\). Subtract from \(F\) the pairings with matrix, inequality and equality multipliers respectively. Interpolate these multipliers affinely from endpoint choices, with matrix multipliers PSD and inequality multipliers nonnegative at both ends. Write the residual as \(\sum r_i(t)y_i\). A valid uniform lower bound is
\[
 \min r_0-\sum_{i>0}\max|r_i|-\max l,
\]
extrema on the segment. For constant multipliers one may instead minimize the entire expression \(r_0-\sum|r_i|-l\) over just the two endpoints.

## Why it works

CHECKED. Cone membership survives convex interpolation. Residual coefficients have degree at most two, so test the endpoints and any interior vertex. With fixed multipliers the combined floor is concave. Endpoint floors need not bound the interpolated certificate's residual with moving multipliers. Take \(F=0,\ g=1-t,\ \mu=1+t\). The residual \(t^2-1\) vanishes at the ends and equals \(-1\) in the middle.

## Limits

Freeze nonlinear data and include a proved error envelope. Separate extrema can be wasteful when coefficients peak at different points. I did not replay the source's interval tables.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED endpoint test. Write the action as \(\beta S\). For a left-invariant single-link derivative \(D\), smooth \(F\) and \(t=1/\beta\), Haar integration by parts gives \(\mathbb E[t\,DF-F\,DS]=0\), affine in \(t\) at fixed moments. At \(t=0\) every point measure on centre-valued links passes these rows, since the derivative of the fundamental real trace at \(\pm I\) vanishes. One can gauge average such measures. Thus any continuous target inconsistent with these points fails a closed-interval certificate using only these rows and ordinary measure positivity. ARGUED, open for scaled variables or additional constraints. Check costs uniformly in volume before interpolating.
- Intermediate XXZ anisotropies (2026-12-26) — PROVED application on covered ranges. A feasible negative-atom witness requires new rows in the specified relaxation.
