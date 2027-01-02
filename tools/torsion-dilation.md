---
name: A normalized dilation multiplier for torsion
does: Bound mean torsion below by its maximum with an explicit positive curvature remainder.
use_when: A dilation identity loses a boundary flux but level sets have a curvature sign.
kind: bound
field: Elliptic geometry
status: proved
checked: CHECKED the divergence, cancellation and curvature sign by hand.
source: https://arxiv.org/pdf/2612.37164v1 §2.1, pp. 4–8, Eqs. (2.5)–(2.13)
found: 2026-12-28
---

## Statement

PROVED. Let $u$ solve $-\Delta u=1$ on a bounded open convex domain $\Omega\subset\mathbb R^n$, $n\ge2$, with zero Dirichlet data. Put $M=\max u$, $\Omega_t=\{u>t\}$, $T_t=\int_{\Omega_t}(u-t)$. For $0<t<M$,
$$(n+1)(n+2)T_t\ge4(M-t)|\Omega_t|+\int_{\Omega_t}|\nabla u|^3 H.$$
Here $H=\mathrm{div}(-\nabla u/|\nabla u|)$ on regular levels, with integrand zero at the maximum. In particular $(n+1)(n+2)T_0>4M|\Omega|$. CITED Payne's inequality $\lambda_1 M\ge\pi^2/8$ gives the corresponding lower bound $\lambda_1 T_0/|\Omega|>\pi^2/[2(n+1)(n+2)]$.

## Why it works

Center at the maximum. Write $v=u-t$, $R=\sqrt{2(M-t)}$, $g=\sqrt{|\nabla u|^2+2v}$, $h=(2v-x\cdot\nabla u)/g$. CITED gradient bound $g\le R$ gives $2v(y)\ge R^2-|y|^2$ in the ball of radius $R$ by integration along rays. Support $\sqrt v$ by its tangent plane (CITED concavity), maximizing $\sqrt{2v(x)}\sqrt{R^2-|y|^2}-y\cdot\nabla u(x)$ in this ball. This yields $h\ge R$.

CHECKED. The vector $h\nabla u+xg$ has zero normal flux and divergence $(n+1)g-2h-(h/g)\nabla g\cdot\nabla u$. Also $g\nabla g\cdot\nabla u=|\nabla u|^3H$. Integrate, multiply by $R$ and use $(n+2)T_t=\int hg$, $Rh/g^2\ge1$. A strictly curved interior band survives $t\downarrow0$.

## Limits

Uses strict level convexity from Lemma 2.1 for strictness. The gradient and concavity inputs were not independently proved here. The singular outer boundary is avoided using positive levels.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A compact gauge orbit has no matching radial dilation or convex Dirichlet boundary.
