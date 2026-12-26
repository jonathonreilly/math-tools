---
name: Cooperative logarithmic derivatives for a radial affine graph
does: Replace a singular homogeneous affine-maximal profile by a smooth entire solution trapped below its stationary corner.
use_when: A coupled radial equation can fail through a vanishing auxiliary variable and a singular solution gives candidate scaling exponents.
kind: construction
field: Affine differential geometry
status: proved
checked: Codex rederived the scaled trace identity, quotient dynamics and face signs. The finite corner is included in the accompanying Lean checks.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-Nonquadratic-Affine-Maximal-Graph-in-Dimension-Ten-October-5-2026/affine-maximal-dimension-ten.pdf §§2–4, radial reduction, origin and invariant box
found: 2026-12-22
---

## Statement

**PROVED.** For $m\ge1$, $k=m+2$, $\gamma=(m+3)/(m+2)$, let $F,P>0$ be smooth on an open set in $\mathbb R^m$, with $H=D^2F>0$,
\[
 \det H=FP^{-\gamma},\qquad \operatorname{tr}(H^{-1}D^2P)+kP/F=0 .
\]
Then $u(x,t)=\sqrt{F(x)^2+t^2}$ has positive Hessian and
$\operatorname{cof}(D^2u):D^2[(\det D^2u)^{-(m+2)/(m+3)}]=0$.
For $m=9$ there is a radial solution on all of $\mathbb R^9$ with $F(0)=P(0)=1$ and Hessians $I,-11I/9$ at zero. The resulting graph is nonquadratic already on the $t$-axis.

## Why it works

**CHECKED.** The Hessian quadratic form is $FH/u+(F^2/u^3)(dt-t\,dF/F)^2$. In the shear basis killing the second term on horizontal vectors, the determinant power is $P h(t/F)$, $h(z)=(1+z^2)^{k/2}$. The trace separates since $(1+z^2)h''-mz h'=kh$. With $r=|x|,y=F'$ the equations become
\[
 y^{m-1}y'=r^{m-1}FP^{-\gamma},\qquad
 (y^{m-1}P')'=-k r^{m-1}P^{1-\gamma}.
\]
For $s=r^2/2$ write $F=f(s),P=p(s)$. Given trial $f,p$ near one, take
$q^m=m\int_0^1 v^{m-1}(fp^{-\gamma})(v^2s)\,dv$ and $j=\int_0^1 v^{m-1}p(v^2s)^{1-\gamma}\,dv$. Integrate $f_s=q,p_s=-kjq^{1-m}$ from $(1,1)$. Positive compact ranges make this a contraction on a small two-sided interval in $s$. Differentiating the averages bootstraps smoothness.

**PROVED, quotient CHECKED.** Put $A=ry/F,B=ry'/y,C=-rP'/P$ and crucially $D=C/B$. In log radius for $m=9$,
\[
 \dot A=A(1+B-A),\quad
 \dot B=B(9+A+12BD/11-9B),\quad
 \dot D=(11-D)A-8D+BD(1-D/11).
\]
This follows from $\dot C=C(1+C-8B)+11AB$. On the box between zero and $(9/2,7/2,33/7)$ all cross derivatives are nonnegative, the upper corner is stationary, and the low-face components are $0,0,11A$. The initial orbit enters from $(0,1,0)$. Squared distance to the box satisfies a Gronwall inequality by local Lipschitz continuity and the inward face signs. Hence $C\le33/2$, and integrating gives $P(r)\ge P(r_0)(r_0/r)^{33/2}$ for $r\ge r_0>0$. The other logarithmic bounds control $F,y$ and then $P'$, excluding finite-time exit.

## Limits

**CHECKED.** Global positivity at every finite radius supplies no uniform lower Hessian bound. The corner comes from the exponents of a singular solution. Different equations need a new stationary upper corner and sign check.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), speculative.** For exact coupled scale inequalities seek a ratio that makes the cross derivatives nonnegative. Test the change at a zero denominator and under the abelian control first. No finite closed system for the Wilson defect was identified.
