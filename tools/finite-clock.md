---
name: A finite clock for unbounded observation times
does: Embed every finite segment of a spherical polynomial flow in a uniformly rectifiable flow while preserving its signal integral.
use_when: An infinite family of time horizons is needed but each orbit must stop moving in finite total length.
kind: construction
field: Polynomial dynamics
status: proved
checked: CHECKED the invariant radii, time change, cost bound and realization of arbitrary intervals by hand. No arithmetic encoding assumed.
source: https://hexagonmath.org/2612.09705v1 §6, both versions of the clock
found: 2026-12-29
---

## Statement

PROVED for the paper's normalized data. CHECKED the general form here. Let $A(v)$ be real skew symmetric and $G(v)$ real scalar, all entries homogeneous polynomials of the same even degree $m\ge2$. On the unit sphere consider $dv/d\theta=A(v)v$ with $|A(v)v|\le M$. Add two constant coordinates $b,t$ and a pair $p,z$. On the larger unit sphere, with $R=|y|$, use
$$\dot y=btz^2 A(y)y,\qquad \dot p=bR^m(R^2+t^2)z^2,\qquad \dot z=-bR^m(R^2+t^2)pz,\qquad S=btz^2 G(y).$$
This polynomial system has total length at most $\pi+M$ on every entire orbit and finite $\int |S|$ on each. Every finite forward segment of an original orbit occurs as $v=y/R$ on a forward segment with $\int S\,d\tau=\int G\,d\theta$ and the same absolute integrals. Thus the supremum of the absolute integrals on the new entire orbits equals the old supremum, even when infinite.

## Why it works

CHECKED. The two radii $R$ and $\sqrt{p^2+z^2}$ are constant. At $bRz=0$ everything stops. Otherwise $p$ is strictly monotone and its limiting values are the extremes of the clock circle. The pair runs one semicircle. For $R>0$,
$$d\theta=btR^m z^2\,d\tau=\frac{t}{R^2+t^2}\,dp,\qquad S\,d\tau=G(v)\,d\theta.$$
Total absolute simulated time is at most $2|t|/(R^2+t^2)\le1/R$, so multiplying the speed bound by $R$ pays for the duration. Take $b=1/4,p=0,t=R$, initial $z>0$ set by unit norm. The available forward time $z(0)/(2R)$ exceeds any chosen finite time for sufficiently small $R$. Any finite interval can be started at its own left endpoint.

PROVED variant. Add a rotating pair $(u,w)'=S(-w,u)$, setting the initial total norm including this pair to one. Its length separately is its radius times $\int|S|$. A fixed radius $1/4$ still permits all horizons. This converts the unbounded observation supremum into unbounded length supremum while preserving individual rectifiability.

## Limits

The clock is polynomial because $R^m$ is polynomial. The direction is immaterial at $R=0$. Actual elapsed time need not be bounded. If velocities are scaled before embedding, multiply $G$ by the same positive factor to preserve the integral. With the rotating pair the uniform length bound can fail.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED failure test for a compactness argument. Take $A=0$ and $G(v)=|v|^m$. The individual absolute integrals are finite but their supremum is infinite even on a compact sphere with bounded path length. Thus controlling the length of a family of effective coupling trajectories and pointwise finiteness of a pressure integral cannot alone give the uniform estimate. No direct Wilson application.
