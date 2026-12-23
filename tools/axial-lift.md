---
name: Five-dimensional superharmonic lift
does: Turn a singular first-order drift inequality on a half-plane into rigidity from one interior or axial zero.
use_when: A nonnegative defect vanishes quadratically at an axis and its Laplacian has a radial drift of unknown sign.
kind: rigidity
field: Elliptic PDE and general relativity
status: proved
checked: Codex differentiated the regularized transform and checked the unique radial coefficient and removal of the axis.
source: https://hexagonmath.org/2612.05786v1 §4 five-dimensional superharmonic function and §5 steps 1–3
found: 2026-12-22
---

## Statement

PROVED. Let $D$ be connected and open in $\{(\rho,z):\rho>0\}$ and $A\in W^{2,p}_{\rm loc}(D)$, $p>2$, nonnegative with $\Delta A\le|\nabla A|/\rho$ almost everywhere for the flat two-dimensional Laplacian. Then
$$G(q,z)=\frac{\sqrt{A(|q|,z)}}{|q|},\qquad q\in\mathbb R^4,$$
is superharmonic on the lifted domain. Either $A>0$ or $A\equiv0$. If $D$ is the full half-plane and $A/\rho^2$ extends continuously with value zero at one axial point, then $A\equiv0$.

## Why it works

Take $F=A+\epsilon$ and $G_\epsilon=\sqrt F/\rho$. CHECKED that
$$2\rho^2G_\epsilon\Delta_5G_\epsilon
=\Delta A+A_\rho/\rho-|\nabla A|^2/(2F)-2F/\rho^2
\le-\tfrac1{2F}(|\nabla A|-2F/\rho)^2.$$
The sign passes to the local uniform limit off-axis. Where the ratio is continuous up to the axis the lift is locally bounded. A tube cutoff of radius $\delta$ loses $O(\delta^{-2})$ in derivatives against $O(\delta^4)$ volume. This extends the distributional sign across the line. Apply the minimum principle. In the source $A=-\alpha$ after a first maximum test, and the axial trace is half the square of a derivative of a function tending to zero at both ends.

## Limits

With drift coefficient $k/\rho$ in the lifted Laplacian, the worst quadratic for $s=\rho|\nabla A|/F$ is $(k-1)s-s^2/2-2(k-2)$. For $k\ge2$ its maximum is $(k-3)^2/2$, leaving only $k=3$ in this argument. Without a bounded lift an axial singularity can carry a distributional source. I did not independently verify the global Weyl chart or all matter models.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A continuous two-parameter interpolation of box pressure would first need this exact one-sided elliptic inequality and an axial zero. Positivity and dyadic comparison alone provide neither.
- ARGUED — relevant to rigidity of stationary axisymmetric Einstein matter with sign-controlled stresses. A horizon rod or surface layer requires a separate boundary argument.
