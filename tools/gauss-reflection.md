---
name: Reflection of a harmonic plane field at conformal infinity
does: Propagate one constant direction in the conformal Gauss planes to get two hyperbolic minimal germs.
use_when: Analytic Cauchy data are available at a singular conformal boundary.
kind: local-to-global
field: Conformal differential geometry
status: proved
checked: Codex checked the reflection differential, rank argument and transversality by hand.
source: https://arxiv.org/abs/2612.40138 pp. 11–14, Lemmas 3.2–3.4 and Theorems 3.5–3.6
found: 2026-12-26
---

## Statement

PROVED. Work in $\mathbb R^{n+1,1}$ with one negative square. Model $S^n$ by future null rays. Let $[Y]$ be a real analytic conformal Willmore immersion near $v=0$ in $z=u+iv$. Write $V=\operatorname{span}(Y,Y_u,Y_v,Y_{z\bar z})$. For a fixed spacelike unit $e$, assume on the arc
\[
Y\perp e,\qquad e\in\operatorname{span}(Y,Y_u,Y_v),\qquad
\operatorname{pr}_{V^\perp}Y_{zz}=0.
\]
Then $e\in V$ locally and $x=Y/|\nu|-\operatorname{sgn}(\nu)e$, $\nu=\langle Y,e\rangle$, immerses either open side minimally in the future unit hyperboloid of $e^\perp$.

To generate data, take a round unit-speed analytic arc $\beta\subset S^{n-1}$, $Y=(1,0,\beta)$, $e=(0,1,0)$, $\widehat Y=Y''+|\beta''|^2Y/2$. Start with the plane spanned by $Y,\widehat Y,Y',e$, transverse tangent $e$ and any analytic normal component of $\widehat Y_v$ in the adapted frame. CITED in §3.4, the generalized Willmore Björling theorem supplies the germ. Zero normal datum gives reflection symmetry of the lift.

## Why it works

CHECKED. The second derivatives $Y_{uv},Y_{vv}$ have no normal component on the arc, by the complex equation and the definition of $V$. Hence $A=dV(\partial_v)$ annihilates $e$. Reflection $R$ normal to $e$ fixes $V$ there and takes $A$ to $A R|_V=A$. The Willmore Gauss map is harmonic, so the analytic harmonic equation recursively fixes all higher transverse derivatives from these two data. The reflected plane agrees throughout. On invariant planes $(1-R)/2$ has locally constant integer trace, initially one. Thus the line survives. Conformality forces $\nu_v\ne0$. In hyperbolic coordinates $V$ is spanned by $x\pm e,x_u,x_v,x+H$ with $H$ the mean curvature vector, so containing $e$ forces $H=0$.

## Limits

Local only. Invariance of a plane alone also permits a plane in $e^\perp$. Symmetry of the surface needs more than propagation of the plane. I did not rebuild the Björling existence theorem or verify global torus closure.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Reflection positivity supplies no analytic harmonic Gauss map for the pressure defect. Fail the proposed analogy as soon as one lacks a closed equation for both Cauchy data.
