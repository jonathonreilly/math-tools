---
name: Preserving a viscosity inequality by penalized barycenters
does: Turn a sharp Jensen defect into a touching subsolution with a positive unshifted gap.
use_when: Test directions move the constituents with a common time speed and relative velocities proportional to offsets.
kind: comparison
field: Degenerate elliptic PDE
status: proved
checked: Codex checked synchronization, affine variance cancellation and the equality conditions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Interior-C1alpha-Estimates-for-Infinity-Harmonic-Functions-October-4-2026/interior-c1-infinity-harmonic.pdf §5, barycentric envelope, common-time lemma and extremal contact
found: 2026-12-26
---

## Statement

**PROVED** Let \(f\) be continuous on \(\mathbb R^m\times(0,\infty)\), with \(|f(x,t)|/|x|^2\to0\) uniformly on compact time intervals at spatial infinity. Suppose every upper \(C^2\) test satisfies \(D^2\phi[(\nabla_x\phi,1)]\ge0\). For \(c\in\mathbb R\) the function
\[
 W(x,t)=\sup_{\theta_i>0,\ \sum\theta_i=1,\ \sum\theta_i y_i=x}
 \left(\sum\theta_i f(y_i,t)-\frac{\sum\theta_i|y_i-x|^2}{2t}\right)-ct
\]
over finite configurations is a continuous subsolution of the same inequality. Its difference from \(|x|^2/(2t)\) is concave in \(x\). If the Jensen excess is at most \(\kappa r\) for every such configuration, \(r^2=\sum\theta_i|y_i-x|^2,\ \kappa\ge0\), choose \(c=\kappa^2/2\). Then \(f-ct\le W\le f\). Equality at the top requires and suffices for an attaining configuration saturating the Jensen bound with \(r=\kappa t\).

## Why it works

Subtracting the spatial paraboloid gives a concave majorant. To see attainment, minimize over slopes \(A\) the maximum of \(f(y,t)-|y|^2/(2t)-A\cdot(y-x)\). Subquadratic growth confines maximizers and testing a unit step against \(A\) bounds minimizing slopes. Separation forces \(x\) into the convex hull of maximizers, yielding a finite configuration.

**CHECKED** At an upper test \(\phi\) fix these weights, let \(X=\sum\theta_i y_i\), and test the weighted sum by \(\phi(X,t)+ct+\sum\theta_i|y_i-X|^2/(2t)\). Separate times and penalize \(\lambda\sum(t_i-\bar t)^2/2\) using the average time in the test. Strictify by a quartic. **CITED** The viscosity theorem of sums permits evaluating the Hessian in the individual directions \((q_i,1)\), where \(q_i=\nabla_x\phi+(y_i-X)/t\). Send its matrix error to zero before sending \(\lambda\) to infinity. The synchronization penalty annihilates this direction. At time \(t+h\) each offset has factor \(1+h/t\), so the variance divided by twice the time is affine along it. Only the desired test Hessian remains. The contact criterion follows by completing the square.

## Limits

The lemma does not guarantee a nontrivial extremizer. The paper uses compactness of fitted solutions to obtain one. I did not check every extraction. Replacing \(1/t\) by a fixed penalty loses the cancellation. The library's envelope-gap tool instead treats transport of a lower envelope in a first-order equation.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), open as a diagnostic. At fixed torus size subtract bulk first and vary a source in a normalized pressure. Test whether the proposed quadratic penalty dominates the largest source Hessian. If so the envelope is identical to the input, leaving no contact defect. No common-time PDE for this pressure is known here. For the sharp \(C^{1,1/3}\) infinity-harmonic estimate, the challenge is a quantitative defect improvement.
