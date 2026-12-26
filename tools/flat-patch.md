---
name: Oscillatory detection of a hidden cut
does: Excludes a boundary-connected revealed set from a region with constant conditional field when the full residual is a killed planar Gaussian free field.
use_when: Harmonic labels see no jump but the proposed exploration could still have crossed the region.
kind: rigidity
field: Gaussian free fields
status: proved
checked: CHECKED by Codex by radial integration, shell packing and conditional phase removal. The model-specific stopped-field premise was not independently proved.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-joint-scaling-limit-of-critical-Ashkin-Teller-currents-October-6-2026/main.pdf §9, flat patches and complete matching
found: 2026-12-22
---

## Statement

**PROVED.** Let \(h\) be the zero-boundary Gaussian free field on a bounded simply connected planar domain \(O\), normalized to log singularity \(-\log|x-y|\). Exploration information \(\mathcal F\) specifies a relatively closed set \(A\) with \(A\cup\partial O\) connected, simply connected complementary components and an \(\mathcal F\)-measurable distribution \(h_A\). Conditionally on \(\mathcal F\), \(h-h_A\) is the killed Gaussian free field on \(O\setminus A\), extended by zero through \(A\) as a distribution on \(O\). For any fixed ball \(B\Subset O\), almost surely
\[
 h_A\text{ constant as a distribution on }B\quad\Longrightarrow\quad A\cap B=\varnothing .
\]
It suffices that the residual law hold on a neighborhood of the ball on an exploration-measurable event, with the conclusion restricted to that event.

## Why it works

**PROVED, CHECKED.** Use a smooth nonnegative unit mollifier of radius \(u\), \(h_u=\rho_u*h\), \(b\ge0\) smooth supported inside \(B\), and
\[
 X_u=u^{-1}\int b(x)e^{i\beta h_u(x)}\,dx,\qquad \beta^2>2.
\]
The second moment is bounded by a constant times \(u^{-2}\int_0^{O(1)}(u/\max(r,u))^{\beta^2}r\,dr=O(1)\). Against any smooth Gaussian exponential cylinder it is \(O(u^{\beta^2/2-1})\). Density gives weak convergence to zero in \(L^2\), also against external randomness by conditioning on \(h\).

When \(\operatorname{dist}(x,A)\le u\), the **mollified** residual variance is bounded uniformly. Koebe's bounds (CITED) give \(G(z,w)\le\log 2+\log^+(32u/|z-w|)\) on the mollifier in a common component, and covariance is zero between components. Rescale to integrate. On the event of constant mean \(m\), multiply the conditional expectation by \(e^{-i\beta m}\). Its integrand is nonnegative and bounded below by a fixed positive number times \(b/u\) in that neighborhood. If the set meets an inner closed ball, put \(b=1\) on a slightly larger ball. Connectedness supplies points at radial spacings \(3u\) up to a fixed radius. Their disjoint radius-\(u/2\) disks have total area at least \(cu\). Pairing with the fixed event indicator times the compensating phase contradicts weak convergence unless the event is null. Exhaust the ball.

## Limits

Constancy only off the cut misses possible singular terms. The conditional residual has to apply to mollifiers **crossing** it. Isolated polar points need not occupy order-\(u\) area. At \(\beta^2=2\) the displayed second moment bound grows logarithmically.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use seen. Test the two requirements independently, weak decay of an oscillatory observable and a definite conditional characteristic function near the cut. Neither follows from positivity of the transfer operator or from four-dimensional power counting.
