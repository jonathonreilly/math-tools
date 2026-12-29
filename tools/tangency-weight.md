---
name: Transport through tangencies with a logarithmically affordable Jacobian
does: Bound Gaussian window overlap uniformly in the shell radius by putting a vanishing Jacobian inside a Poisson estimate.
use_when: A projection folds at a tangent and a pointwise overlap count grows there, while the flow crosses the fold transversely in time.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by changing angular variable and integrating the negative logarithm at the crossing.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/angular.pdf §§2–3, pp. 2–3, equations (2)–(4)
found: 2026-12-28
---

## Statement

PROVED. On the plane let $R>2K$, $K\ge1$, $M\in\mathbb R$, $s=|z|$, $e=z/s$, and let $E$ consist of
\[
 |s-R|\le K,\quad |R(x\times e)-M|\le K(R+|x\cdot e|+|x|/R).
\]
The cross denotes the signed planar determinant. With $w=\min(1,|(x+2tz)\cdot e|/R)$ and $P_\tau(t)=\tau/[\pi(\tau^2+t^2)]$, $\tau>0$,
\[
 \sup_y\int 1_E(y-2tz,z)w(t,y-2tz,z)\,dz\lesssim K^2(1+|t|),
 \qquad \inf_{(x,z)\in E}\int P_\tau\log\frac{w}{1+t^2}\,dt\ge-C_\tau.
\]
Enlarging each spatial section to grid squares of fixed side $L$ meeting it costs a constant depending on $L$.

## Why it works

Write $u=y\cdot e,v=y\times e,r=|y|$. Radial integration costs $O(KR)$ and $|v-M/R|\lesssim K(1+|t|+|u|/R+r/R^2)$. CHECKED when the first term dominates use $|dv/d\theta|=|u|$ and $w\le|u|/R$. In the second case integrate the concave $|u|$ from the angle of the clipped target to get at least half the terminal derivative times angular distance, hence length $O(K/R)$. In the last case $|u|\le r/R$ gives length $O(1/R)$ or zero weight. Along each time ray the unclipped scalar has slope $2s/R>1$, so the negative log of $w$ costs at most $2/(\pi\tau)$.
 
Use logarithmic submean for $\exp(-i\zeta|D-z|^2)$ at $-i\tau$, inserting $w/(1+t^2)$ on the real boundary. The second bound pays the geometric mean, the first pays the integrated arithmetic mean. Only a weighted overlap is needed.

## Limits

Uniformity uses time transversality and the planar Jacobian. The paper also cancels a parallel momentum error by subtracting a multiple of the squared-energy residual. I did not check the quantitative summation over all energy windows.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. The needed real transport and a holomorphic boundary estimate are absent for arbitrary gauge configurations.
- Schrödinger observation on all thick planar sets (2026-12-28) — PROVED a partial route when a fixed fraction occupies suitable angular windows. A dispersed distribution may evade every fixed-width test.
