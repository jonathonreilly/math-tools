---
name: A two-optimizer walk with a common reference velocity
does: Control the sum of squared forward and backward velocity errors by the drift of one envelope difference.
use_when: The two optimal steps disagree, and only directional convexity is available.
kind: multiscale
field: Viscosity solutions and probability
status: proved
checked: Codex recomputed the four slacks, optimized both perturbations and checked the direction of the joint limit inequalities.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Interior-C1alpha-Estimates-for-Infinity-Harmonic-Functions-October-4-2026/interior-c1-infinity-harmonic.pdf §§4, 6–7, quadratic envelopes, one-step drift and stopped localization
found: 2026-12-26
---

## Statement

**PROVED** Write \(P_l f(x,t)=\sup_y(f(y,t+l)-|y-x|^2/(2l))\) and \(M_l v(x,t)=\inf_y(v(y,t-l)+|y-x|^2/(2l))\), with length zero the identity. Take continuous \(f\) on positive times and \(v\) on all times with locally time-uniform subquadratic spatial growth, spatial domain \(\mathbb R^m\). Assume \(f\) is a viscosity subsolution and \(v\) a supersolution of \(D^2u[(\nabla_xu,1)]=0\) (upper tests nonnegative, lower tests nonpositive), and \(f(x,t)-|x|^2/(2t)\) concave in \(x\). Let \(t>\epsilon>0,\ z=(x,t)\). Choose optimizers \(x+2\epsilon Q_+\) for \(P_{2\epsilon}f(z)\) and \(x-2\epsilon Q_-\) for \(M_{2\epsilon}v(z)\). Put \(z^\pm=(x\pm\epsilon Q_\pm,t\pm\epsilon)\), \(Q_0=\nabla_xP_\epsilon f(z)\), \(J=(P_\epsilon f-M_\epsilon v)/(2\epsilon)\). Then
\[
 \frac{J(z^+)+J(z^-)}2-J(z)
 \ge\frac{|Q_+-Q_0|^2+|Q_--Q_0|^2}{16(1+\log 2)}.
\]

## Why it works

**CHECKED** Straight-path costs split equally. Multiply drift by \(4\epsilon\). The cost differences cancel, leaving four nonnegative slacks. Two are \(D=f+P_{2\epsilon}f-2P_\epsilon f\) and \(e=P_\epsilon f(z^-)+\epsilon|Q_-|^2/2-f(z)\). The others are \(2M_\epsilon v-v-M_{2\epsilon}v\) and \(v(z)+\epsilon|Q_+|^2/2-M_\epsilon v(z^+)\). These are length curvature and using the start as opposite competitor.

**PROVED** Along \(x(l)=x+d+l(b-d)/(2\epsilon)\), adding \(|b-d|^2 l\log l/(4\epsilon^2)\) makes \(P_l f(x(l),t)\) convex in length. Use its midpoint inequality. The spatial lower and upper quadratic remainders of \(P_l f\) are \(-|h|^2/(2l), |h|^2/(2t)\) by freezing the optimizer and completing the square under semiconcavity. Testing \(x+d\) from \(z^-\) gives
\[
 D+e\ge (Q_0-Q_+)\cdot b+(Q_0-Q_-)\cdot d
 -(1+\log2)(|b|^2+|d|^2)/\epsilon.
\]
Maximize both squares. For a fair sign walk sum the drift up to a bounded stop. The reference motion is a martingale. Error travel is bounded by \(\epsilon\sqrt{\#\text{steps}}\) times the square root of summed squared errors.

## Limits

One needs a uniform upper expectation and a finite starting value of \(J\) to pass to unbounded walks. The [common endpoint argument](common-endpoint.md) records the endpoint and all scale marks in one joint limit. Closed localization events retain their lower probability bounds, so the limsup has positive probability without independence. Away from contact \(J\to-\infty\) locally uniformly when \(f<v\). I did not reconstruct all exit estimates or the viscosity proof of path convexity.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), worth testing on centered responses of two neighboring slab lengths. First look for opposite optimizers with exactly matching step costs and a common coercive Hessian. Convexity of the log trace alone can give zero drift for a degenerate leading space. The [tripled-slab test](tripled-slabs.md) instead sums the drift of the top weight, with an explicit two-state obstruction to a finite horizon. For sharp infinity-harmonic gradient regularity test whether the stopped errors improve geometrically.
