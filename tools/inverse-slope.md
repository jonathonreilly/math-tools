---
name: Inverse square root interpolation for marginal gains
does: A geometric-mean integral inequality implies convex reciprocal gain.
use_when: One controls averages of a nonnegative marginal rate along all chords.
kind: bound
field: Convex analysis and tensor geometry
status: proved
checked: Chord barrier, layer integration and endpoint constants by Codex (hand check)
source: https://hexagonmath.org/2612.05793v1 §3.6, pp. 14–15
found: 2026-12-22
---

## Statement

PROVED, analytic step. Let $\psi>0$ be finite upper semicontinuous on a convex cone of parameters and suppose
$$\int_0^1\psi((1-v)x+vy)\,dv\ge\sqrt{\psi(x)\psi(y)}$$
on every chord. Then $\psi^{-1/2}$ is convex. Set $\Phi(x,s)=s/\sqrt{\psi(x/s)}$. If this is nondecreasing in $s>0$ and $G(x,p)=\int_p^\infty\Phi(x,s)^{-2}ds$ is finite for $p>0$, then $1/G$ is jointly convex.

## Why it works

CHECKED. The inverse square of a positive affine function has interval mean equal to the geometric mean of its endpoint values. A connected component below this interpolant has endpoints at or above it by upper semicontinuity, contradicting the chord bound. The perspective $\Phi$ is convex. Interpolate $x,p$ and separately $c_i=\Phi(x_i,p_i)$ linearly. For each $t\ge1$, lengths of $\{s\ge p:\Phi(x,s)\le ct\}$ dominate interpolated endpoint lengths. Integrating with $2t^{-3}dt$ gives $c^2G\ge\sum_i w_i c_i^2G_i$ since the integrated indicator is $\min(1,c^2/\Phi^2)$, uncapped at endpoints. Cauchy gives $1/G\le\sum_i w_i/G_i$.

## Limits

The paper allows zero slopes with infinite reciprocals. This version avoids that boundary. The chord inequality is substantial. The paper obtains it by pricing two nearby pivot radii, tracking the switching point and taking a one-sided limit. I checked the conversion, not its full pricing argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Try this only if a nonnegative Wilson response satisfies the all-chord inequality. The function $e^x$ satisfies it yet grows unboundedly. Shape alone cannot produce the required smallness. Failed as a stand-alone estimate.
