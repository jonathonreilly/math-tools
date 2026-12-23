---
name: Arc overlap obstruction to quasiconcavity
does: A signed pair of planar overlap integrals rules out a lower contact with convex upper level sets.
use_when: A comparison extremum involves two thresholds and competing fixed angles.
kind: comparison
field: Geometric inequalities
status: proved
checked: Intersection radius, tangent sign estimate and endpoint integration by Codex (hand check)
source: https://hexagonmath.org/2612.05793v1 §5, equations (5.1)–(5.5), Lemma 5.1, pp. 18–21
found: 2026-12-22
---

## Statement

PROVED. For unit vectors at angle $\phi$ in the plane let $I_\phi(x,y)$ integrate $h(|z|)\,dz$ where their dot products with $z$ exceed $x,y$ respectively. Take $2\pi h(b)=(1+1/d)(1+b^2/d)^{-(d+3)/2}$ for integer $d\ge1$ or its Gaussian limit, or $h(b)=1/(2b^3)$ for positive thresholds. If $x\ge|y|,\ x+y>0,\ 0<\beta<\pi,\ y>x\cos\beta,\ \beta\le\theta\le\pi,\ 0\le\sigma\le1$, then
$J=-2I_\beta+\sigma I_\theta$ has nonzero gradient and positive second derivative along its level tangent. No function with convex upper level sets on an open neighborhood can touch $J$ plus a constant from above there. The ordering $x\ge |y|$ applies only at the contact point. Keep the angles fixed for both tangent displacements.

## Why it works

PROVED. Write $p=(x+y)/2,q=(x-y)/2,r=q/p,T=\cot(\beta/2)$. With $t=\cot(\phi/2)$ the line intersection radius satisfies $b^2=(1+t^2)(p^2/t^2+q^2)$. Arc overlap loses one unit of angular length per angle above this radius. Differentiate after integrating in angle. Under probability proportional to $(2-\sigma{\bf1}_{t<\cot(\theta/2)})h(b)dt/t^2$ on $(0,T)$, put $m=Et^2,\ k=rm,\ M=-bh'/h$. Then $J_p>0,\ J_q/J_p=k$ and
$$pJ_{(-k,1),(-k,1)}/J_p=m+k^2-E[M(k-rt^2)^2/(1+r^2t^2)].$$
CHECKED sign argument. Since $rT^2<1$, $M$ decreases weakly in $t$. Add the nonnegative covariance term $(1-k)E[M(k-rt^2)]/(1+r)$ to the subtracted expectation. Dividing by $m+k^2$ gives at most $E[g\,r(1+t^2)(1-t^2/m)/((1+r)(1+rt^2))]$, $g=t(\log h(b(t)))'$. Drop the negative part. Use $(T^2-m)(1-t^2/m)=(T-t)^2-(m-Tt)^2/m$ and the prefactor strictly below one. Integration by parts gives $E[g(T-t)^2]\le T^2-m$ because the weight multiplier jumps upward. Both tangent displacements now increase $J$, impossible at contact.

## Limits

The angles stay fixed in the supporting function even when the trial geometry varies. I did not check all limiting stationary configurations in §§6–7.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A radial Gaussian comparison alone cannot distinguish the interacting gauge groups.
- Asymptotic tensor rank (2026-12-22) — PROVED application. The two densities handle Gaussian projections and reciprocal radial data with the same contact argument.
