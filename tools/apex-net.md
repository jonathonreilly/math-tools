---
name: Excising a singular apex by a velocity net
does: Realizes an integrated area bound for a ray-dependent velocity field with no continuous value at the common tip.
use_when: A moving-grid theorem works away from the tip and the velocity set there has small covering numbers.
kind: local-to-global
field: Convex geometry
status: proved
checked: Codex checked the derivative, quadratic inversion, area coefficient and the covering-number estimate
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Slope-field-perturbations-of-the-two-cylinder-covering-September-27-2026/main.pdf §6, Angular fields with square-zero differential, using the finite approximation from the companion
found: 2026-12-26
---

## Statement

**PROVED** in the polynomial case below. **CHECKED** generalization. Let $H\ge0$ be continuous on $[-1,1]$ and $v,w$ be $C^1$ on a neighborhood with $v'(p)=pw'(p)$ on this interval. For $h>0$ the family
\[
 (s,pt+s v(p),h(t+s w(p))),\quad |s|\le1,\quad |p|\le1,\quad 0\le t\le H(p)
\]
can be covered by finitely many infinite cylinders with compact parallelogram bases of total perpendicular area at most
\[
 h\int_{-1}^1\frac{H(p)^2}{2\sqrt{1+v(p)^2+h^2w(p)^2}}\,dp+\epsilon
\]
for every $\epsilon>0$, even when the velocities are multivalued at the tip.

More generally, for a bad set of intercepts within sup distance $\rho$ of one point in the unscaled plane, if the velocities have an $N(\rho)$-point sup-norm $\rho$-net, all segments $|s|\le1$ there cost at most $16h\rho^2N(\rho)$. This tends to zero if $N(\rho)=o(\rho^{-2})$.

## Why it works

Away from $t=0$, the derivative in intercept coordinates is $t^{-1}(v',w')^T(1,-p)$ and squares to zero. **CITED** [moving squares](moving-squares.md) applies after fixing the cutoff $t\ge\rho$. The area element is $t\,dp\,dt$. At the tip use one square of radius $2\rho$ per net velocity. Its radius absorbs both intercept and velocity errors. Bounded angular derivative makes $N(\rho)=O(1/\rho)$.

**PROVED example.** Set $h=\sqrt2,c=1/2,\ V(p)=c(1+p^2)/2,\ W(p)=cp,\ A(p)=c^2p^2V(p)$ and take $v=kV,w=kW,H=c+k^2A+k^3$, $0<k<1$. Add the second family with velocities negated and physical map $(s,b_1,b_2)\mapsto(b_1,s,h(1-b_2))$. Together they cover $|y|\le z,\ |x|\le1-z$ at height $hz$, $0\le z\le1$. Invert $y=rz+kcx(1-r^2)/2$ and $x=q(1-z)-kcy(1-q^2)/2$ on the increasing branches, so $t=z-kcxr,t'=1-z+kcyq$ are nonnegative. A double miss gives $t,t'>c$ and hence $|x-cq|,|y-cr|\le3kc$. In
\[
 (1-kcrq)(t-c)+(1+kcrq)(t'-c)=k^2c(xqV(r)+yrV(q))
\]
the left side exceeds $k^2(A(r)+A(q))+(2-c^4)k^3$, while the right is at most $k^2(A(r)+A(q))+6c^3 k^3$ by monotonicity of $V$ in $p^2$. This is impossible. **CHECKED** $\int A=8c^3/15$ and $\int(V^2+2W^2)=34c^2/15$, giving per-family cost divided by $h$ of $1/4-k^2/480+O(k^3)$ before approximation.

## Limits

Fix the tilt first and use an error smaller than its saving. The count for regular pieces need not remain bounded as the apex cutoff vanishes. The simple net estimate gives no vanishing cost for a full two-dimensional velocity disk.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Small covering area would need a uniform density bound and does not by itself control the trace.
- Sharp cylinder covering constant (2026-12-26) — ARGUED, open. Try a broader angular velocity family by integrating $v'=pw'$ and checking both boundary tangencies before the overlap calculation.
