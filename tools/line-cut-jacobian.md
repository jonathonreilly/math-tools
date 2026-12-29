---
name: Matching cut length to the line-coordinate Jacobian
does: Obtain a sharp integrated line inequality and a nonnegative local equality defect from a one-dimensional mass split.
use_when: A line integral is raised to a power and integrating over pairs of points introduces their separation.
kind: bound
field: Convex and integral geometry
status: proved
checked: CHECKED by Codex. Derived the angular derivative, the cubic square completion and the affine Jacobian.
source: https://hexagonmath.org/2612.09645v1 §1, mass cut and equality cases.
found: 2026-12-28
---

## Statement

PROVED in the star-body case. CHECKED analytic form. Let $H>0$ be continuous on $\mathbb R^2$ with $V=\int H^3<\infty$. On almost every line $k(x)=H(x,mx+b)$ suppose $A=\int k^2$ and $\int(1+|x|)k^3$ are finite. For measurable $d=d(m,b)>0$ in $L^3(dm\,db)$,
\[
6\int d^2 A\le4\pi\int d^3+V^2,\qquad 2\int A^3\le\pi^2 V^2.
\]
In the first bound equality requires and suffices that $r(x)=d k(x)$ a.e. on almost all lines, where $F=\int_{-\infty}^x k^3$, $G=\int_x^\infty k^3$ and $r=\sqrt{FG}$.

## Why it works

CHECKED. $\arcsin((F-G)/(F+G))$ increases through an angle $\pi$ with derivative $k^3/r$. Integrate the exact identity
\[
r^2+2d^3 k^3/r-3d^2 k^2=(r-dk)^2(r+2dk)/r .
\]
Twice $\int FG$ is $\iint |u-v| k(u)^3 k(v)^3\,du\,dv$. The map from $(m,b)$ to the heights at $u,v$ has Jacobian $|u-v|$, so integration gives $V^2$. For the second inequality set $d=A/\pi$ **on each line before integration**, avoiding an a priori $L^3$ assumption on $A$. At equality $((F-G)/r)'=(F+G)^2/(2d^3)$, so $k^{-2}$ is quadratic.

PROVED use. For a star body in three dimensions of volume $4\pi/3$ with continuous positive radial function $\rho$, take the even root mean square $h(X)$ of $\rho(\pm X/|X|)/|X|$. Then $H=h(x,y,1)$, $d=h(m,-1,b)$ and $\int d^3=V\le2\pi$. This forces $\int d^2 A\le2\pi^2$. The line equality with this second choice yields $h(X)h(Y)\le h(X\times Y)$ on independent pairs. Multiplication on an orthonormal triple bounds $h$ by one, forcing a ball by volume.

## Limits

ARGUED. The Jacobian match is specific to the affine parametrization and the two-point cut. I did not replay the author's Lean or Nanoda reports, or check all lattice thinning estimates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A cut in transfer time gives a separation factor, but no two-parameter change of variables cancelling it for the Wilson measure is known here.
- Unit distances in the plane and sphere (2026-12-28) — ARGUED, the paper treats perpendicular pairs on the unit sphere from primitive lattice points of fixed shapes. Test angular concentration or a varying shape before extending to arbitrary point sets.
