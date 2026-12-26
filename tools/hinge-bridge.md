---
name: Bridge conditioning for a uniform hinge moment
does: A convex contractive endpoint map bounds the second overshoot moment by the first with a constant independent of drift stiffness.
use_when: A low-temperature estimate loses a large derivative bound when a diffusion enters a penalized half-line.
kind: bound
field: Stochastic analysis of random constraints
status: proved
checked: CHECKED by Codex — derived the size-biased tail comparison, including the half-normal constant. The PDE producing the drift was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Microscopic-jamming-in-the-negative-spherical-perceptron-September-24-2026/build/main.tex#L3360-L3456 §5, residual moments under decreased variance
found: 2026-12-22
---

## Statement

**PROVED, endpoint step.** Given an auxiliary random variable, let \(b\sim N(0,v)\), \(0<v\le1\), still independent of it. Suppose conditionally \(T\) is an increasing convex 1-Lipschitz map with \(T(b)\ge b\) everywhere and \(T(b_0)=-1\) for some \(b_0\). Then \(X=(-1-T(b))_+\) satisfies
\[
 E X^2\le\sqrt{\pi/2}\, E X.
\]
In the paper \(T\) is the endpoint of \(dZ=dB+d(t,Z)dt,\ Z_0=0\), at fixed bridge \(B_t-tB_v/v\), for nonnegative decreasing convex spatial drift with bounded first derivative. A smooth drift with bounded spatial derivatives and bounded \(d(t,0)\) suffices.

## Why it works

**CHECKED.** The first variation with respect to \(b=B_v\) solves \(J'=1/v+d_zJ,\ J(0)=0\), giving \(0<J(v)\le1\) with a positive lower bound for each fixed drift. The second variation has source \(d_{zz}J^2\ge0\). The endpoint dominates \(b\) and crosses \(-1\) at \(b_0\le-1\).

For \(s=b_0-b\ge0\), \(R(s)=-1-T(b_0-s)\) is increasing concave, \(0\le R\le s,\ R(0)=0\). Under density proportional to \(e^{-(b_0-s)^2/(2v)}\), \(ER^2/ER\le E[sR]/ER\le E[s^2]/E[s]\) since \(R/s\) decreases. The last ratio is the mean under the size-biased density. Relative to \(s e^{-s^2/2}\) its log slope is \(b_0/v-(1/v-1)s\le0\), so its mean is at most \(\sqrt{\pi/2}\). Integrate the conditional inequality before taking a ratio.

## Limits

**CHECKED.** The derivative lower bound is needed for the endpoint construction, but drops out of the ratio. Nonmonotone folds or conditioning that biases the terminal Gaussian can destroy the comparison.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** A holonomy angle on a compact group folds at the cut locus. Test monotonicity and convexity along a single lifted bridge before using a scalar overshoot estimate. Uniformity in a scalar penalty is useful only if that reduction succeeds.
