---
name: Mean-zero suspension on a protected corridor
does: Convert a periodic planar experiment into autonomous divergence-free motion with a mean-zero clock and eventual steady forcing.
use_when: Only selected trajectories need to experience uniform forward time.
kind: construction
field: Dynamical systems
status: proved
checked: Codex checked the compensation off the corridor, the reparametrization and the differentiated logarithmic clock.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-Computation-with-Eventually-Stationary-Navier-Stokes-Forcing-September-27-2026/manuscript.pdf §§4.3–6, planar routing, spatial clock and scalar clock | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Prefix-Instructions-and-Incompressible-Flows-September-27-2026/manuscript.pdf §§14.4–14.5, corridor compensation and startup | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scalar-Potentials-and-Slow-Clocks-for-Forced-Fluid-Computation-September-27-2026/manuscript.pdf §§3 and 5, onto clocks and startup profiles
found: 2026-12-26
---

## Statement

**PROVED** Let \(V(s,x)\) be smooth on \(\mathbb T\times\mathbb T^2\), planar divergence free with zero planar mean at each phase. Suppose the relevant planar orbits, up to the event being tested or for all time, stay in a compact \(K\) inside a unit-square chart. Choose a smooth cutoff \(\chi=1\) near \(K\) supported inside the chart. Then
\[
 W(x,z)=(V(z,x),\partial_{x_1}(x_1\chi(x)))
\]
is a smooth, autonomous, mean-zero, divergence-free field on the unit three-torus. For \(\nu>0\) and smooth nonnegative \(a\) zero near zero, with all derivatives including order zero bounded and \(\int_0^\infty a=\infty\), \(U=aW\) starts from rest. The prescribed mean-zero force
\(a'W+a^2(W\cdot\nabla)W-\nu a\Delta W\)
gives this exact solution at pressure zero. It is stationary once \(a\) stays one. Every planar visit is preserved and exclusions hold between samples as long as the corridor condition holds.

## Why it works

**CHECKED** The vertical speed integrates to zero and equals one on the entire corridor. It is independent of \(z\). ODE uniqueness gives \((\Phi_s^V(x),s\bmod 1)\) from phase zero with \(s=\int_0^t a\), which covers every finite phase time. The residual has zero mean by periodic divergence. For a tail \(a=1/(1+t)\), all time derivatives of order \(j\) of velocity and force, even after fixed spatial differentiation, are \(O((1+t)^{-1-j})\). For a time-dependent base run directly at \(\log(1+t)\), differentiating \(a^k B(\log(1+t))\) gives \(a^{k+1}(\partial_s-k)B\). Include the extra \(a^2\partial_s V\) term in the residual in that case.

**PROVED** To leave a coordinate free, the paper routes small separately disjoint planar rectangles entirely within the plane. Extract rightmost first, move up to separated parking columns clear of the source band, scale reciprocally there, then insert leftmost first. Pairs with intersecting vertical projections have strictly ordered horizontal intervals. Include the parking paths in \(K\).

## Limits

Clock speed must reverse somewhere. An integrable slowdown gives only finite internal time. A residual with zero mean need not be solenoidal. The scalar-potentials companion also considers an uncompensated unit vertical clock, whose startup has nonzero mean. I did not check all routing margins or the PDE comparison classes.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. This preserves orbits, with no transfer of physical decay rates. A logarithmic clock turns exponential internal decay into a power law.
