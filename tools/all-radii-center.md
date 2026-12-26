---
name: Selecting a noncollapsed center with control at every radius
does: Turns coordinate trace integrals and two global energy budgets into one intrinsic center valid on all scales.
use_when: A global small average is useful only on balls around the same geometrically good point.
kind: multiscale
field: Ricci-flat degeneration
status: proved
checked: Reader derived explicit constants for the box and covering steps and checked the order of summation. The mixed-intersection estimates and limit regularity were not audited.
source: §2, noncollapsed boxes and maximal functions https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Strong-Hyperkahler-SYZ-Conjecture-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Strong-Hyperkahler-SYZ-Conjecture-September-23-2026/build/sections/metric_estimates.tex#L207-L444)
found: 2026-12-26
---

## Statement

PROVED · The paper uses the following selection argument. CHECKED · Let a compact \(N\)-dimensional Riemannian manifold have nonnegative Ricci curvature and volume measure \(\mu\), total mass \(V\). Suppose it has at least \(cV\) disjoint convex Euclidean coordinate boxes of diameter \(\le D\), coordinate volume \(\le W\), \(\mu(Q)\ge m>0\), density \(d\mu/dx\le b\), and \(\int_Q\operatorname{tr}_{\rm eucl}g\,dx\le T\) each. Set
\[
C=2^ND b^2W^{3/2}\sqrt{T}/m^2,\quad
R=\max(1,4C),\quad \delta=cm/2.
\]
For nonnegative integrable \(H,K\) with means \(h,k\), there is one \(p\) in those boxes with
\[
\mu(B(p,1))\ge m/(2R^N),\qquad
\operatorname{avg}_{B(p,r)}H\le 3\cdot5^N h/\delta,\quad
\operatorname{avg}_{B(p,r)}K\le 3\cdot5^N k/\delta\quad(r>0).
\]
Here \(\operatorname{avg}\) denotes a volume average. In the paper the first mean is bounded and the second vanishes in the limit.

## Why it works

CHECKED · Bound distance by length of a straight segment. At parameter \(t\le1/2\) change the first endpoint to the segment point, and after halfway change the second. Inverse Jacobians cost at most \(2^N\). Cauchy–Schwarz bounds the integral of the square root of the trace by \(\sqrt{WT}\), so the average pair distance is at most \(C\). At least half of each box has mean distance at most \(2C\), hence at least half the box mass in radius \(R\) about each such point. CITED · Bishop–Gromov gives the unit radius bound. These candidate centers have total mass at least \(\delta V\).

CHECKED · For either maximal average, select disjoint violating balls whose fivefold enlargements cover the bad set up to exhaustion. Their enlargement cost is at most \(5^N\). Each bad set costs at most \(\delta V/3\), with zero means automatic. No sum over radii appears. For \(H\ge|\nabla U|^2\) and smooth \(U\), a ball Poincaré inequality and summed mean differences on successive half-radii yield \(\operatorname{avg}_{B(p,r)}|U-U(p)|^2\lesssim_N r^2 h/\delta\).

## Limits

ARGUED · This supplies control at one center. Bad centers can remain. Dimension-dependent constants can be fatal. The explicit thresholds above use linear dependence on the means in place of the paper's convenient square root for the vanishing energy.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for physical-space block errors. On a uniform four-torus use a fixed-dimensional ball covering, first proving that the mean error is small and a good block suffices for its consumer. On full link configuration space this route fails the uniformity check since \(N\) grows with volume in lattice units. Sparse bad regions may still dominate a trace.
- Metric SYZ conjecture (2026-12-26) · ARGUED, test for many disjoint boxes with both density and coordinate trace control near a maximal degeneration.
