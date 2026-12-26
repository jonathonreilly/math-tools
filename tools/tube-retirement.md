---
name: Retiring thin periodic tubes before recurrence
does: Control quadratic products of multiscale concentrations by ending each singular description after damping and before self-intersection.
use_when: Periodic copies eventually meet, each scale is initially too large in supremum norm, and only disjoint concentrations can be squared safely.
kind: multiscale
field: Kinetic theory
status: proved
checked: CHECKED by Codex by comparing the two powers in the lattice separation and integrating the square envelope.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-with-local-conservation-for-the-hard-sphere-Boltzmann-equation-October-5-2026/paper.pdf §§ 4–5, separation from the axis and disjointness, § 7 retirement estimate and § 8 small scales
found: 2026-12-22
---

## Statement

PROVED, geometric and summation part. Use the unit three-torus with axial unit vector $(1,\sqrt2,0)/\sqrt3$. Fix $s_j=s_0e^{-j\eta}$, $\eta>0$, $j\ge1$. In one lift let the active sets at scale $s$ lie within transverse radius $Cs$ and axial distance $C(1+t)$ from the origin. Assume the active sets at all scales are simultaneously disjoint in that lift, have combined volume at most $C_T s^2$ on $0\le t\le T$, and retire at $L_s=s^{-1/2}$. Then for sufficiently small $s_0$ all active lattice translates are disjoint. With $A_s(t)$ the projected sets, empty after retirement,
$$
 \int_0^T\!\int\left(\sum_{s<\delta}
 \frac{\mathbf1_{A_s(t)}}{t+s}\right)^2dx\,dt\le C_T\sum_{s<\delta}s.
$$
If at retirement the contribution to a common weighted supremum is at most $Cs^{-b}e^{-\kappa(L_s-t_1)}$ for fixed $b,t_1,\kappa>0$, the sum of all such transfers tends to zero with $s_0$.

## Why it works

CHECKED. A nonzero lattice difference $(k,m,l)$ has transverse length at least $c/(1+|(k,m,l)|)$ by the integer $m^2-2k^2$ if $l=0$, and at least one otherwise. Intersection for larger scale $S$ forces length $\le C'(1+S^{-1/2})$ and transverse length $\le2CS$. The lower bound of order $\sqrt S$ rules this out. Hence no mixed terms occur on squaring. Integrate $s^2/(t+s)^2$ to get at most $s$. The exponential at retirement beats $s^{b+2}$ for all small scales.

## Limits

Retirement is a change of labels preserving total density. Dropping the component would violate conservation. Uniform damping is an additional input, obtained by the source via [two velocity balls](flight-damping.md). The argument alone gives no convergence of collision products in velocity. I did not check all the colored supersolutions.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Winding histories cannot simply be retired before wrapping since the winding contribution itself is wanted. Without a prior uniform damping estimate the transfer cost is uncontrolled.
