---
name: Moving level sets to freeze a steep reaction
does: Realize the same linear correction through state variation on one side and coordinate motion on the other.
use_when: An oscillatory background has uniformly large gradient even at zeros and the derivative of a reaction is too large to estimate.
kind: multiscale
field: Parabolic control
status: proved
checked: Codex verified the variation, transformed Laplacian and pointwise size of the quadratic remainder on smooth slabs.
source: https://hexagonmath.org/2612.07583v1 §5, two growth rates, and §8, correction and transformed coefficients
found: 2026-12-28
---

## Statement

PROVED — Smooth local version of the construction. In the plane $z=(L,Y)$ set $F=e^L\cos Y$ and $n=(\cos Y,-\sin Y)$. Take a smooth cutoff $\zeta$ equal to zero on $L\le1$ and one on $L\ge2$. For a scalar $C^{2,1}$ function $v$ of space and time put
$$H=-\zeta e^{-L}n v,\quad \Phi(z)=z+H,\quad
u(\Phi(z),t)=U(z,t)=F(z)+(1-\zeta)v.$$
On a convex chart with $\|D H\|_{\rm op}\le1/2$ this defines a field on its image. Replacing $v$ by $\epsilon v$, the first variation of $u$ at fixed physical coordinates at zero is $v$ everywhere. On $L\ge2$ every reaction $f(u)$ pulled back to the chart is exactly $f(F)$, independent of $v$. The flat heat operator pulled back to that region has linearization $(\partial_t-\Delta)v$.

## Why it works

CHECKED — Since $\nabla F=e^L n$, inverse-coordinate motion contributes $\zeta v$ to the direct variation $(1-\zeta)v$. With $B=(I+DH)^{-1}$, $G=BB^T$, $p=B^T\nabla U$, two derivatives of the composite give
$$[(\partial_t-\Delta)u]\circ\Phi
=U_t-p\cdot H_t-G:D^2U+\sum_i p_i G:D^2H_i.$$
The linearization at zero also follows from $\Delta F=0$, since moving a zero residual contributes nothing. On a unit slab around $L_0\ge3$, let $V$ bound $|v|,|Dv|,|D^2v|,|v_t|$ and suppose $e^{-L_0}V$ is small. Every variation of $H$ and these derivatives costs $O(e^{-L_0}V)$, with base derivatives of size $O(e^{L_0})$. Expanding the inverse matrix gives quadratic error $O(e^{-L_0}V^2)$. Thus growth $e^{\alpha L_0}$ in $V$ is compatible with decay $e^{-\gamma L_0}$ for $2\alpha+\gamma<1$.

## Limits

At a critical point of the background the required displacement can diverge. In the transition region the nonlinearity still needs ordinary local control. A spatially varying coefficient multiplying the reaction moves with the coordinates and its first variation must be retained. I checked the flat calculation only. The paper also solves a difficult inverse problem on the two sides and uses different norms.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct application. A scalar uniformly regular level coordinate for the plaquette action would fail already at flat fields where its differential vanishes. Recovering the same correction by gauge motion also fails because the action is gauge invariant.
