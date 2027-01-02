---
name: A conformal cap for a collapsed circle orbit
does: Gain boundary convexity of order ε while preserving the boundary metric and positive Ricci curvature through a fixed point.
use_when: A punctured exterior has a small negative normal curvature along a short circle and needs an invariant filling.
kind: construction
field: Riemannian geometry
status: proved
checked: Codex checked the radial derivatives, trace cancellation, uniform choice of c and normal gain. The submersion curvature computation and the smoothing theorem are inputs.
source: https://arxiv.org/pdf/2612.37486v1 §6, Lemmas 6.1–6.3 and Proposition 6.1, PDF pp. 19–23
found: 2026-12-29
---

## Statement

PROVED · Work on the closed Euclidean ball of radius \(r>0\) in \(\mathbb C^2\) with metric \(g_E\). Let \(V(z)=(ia z_1,ib z_2)\) for nonzero relatively prime integers \(a,b\), let \(s=|z|\), \(\lambda=\min(|a|,|b|)\), \(M=\max(|a|,|b|)\), \(D=\varepsilon^2+|V|^2\), \(E=\varepsilon^2+s^2\). For \(0<\varepsilon\le r,\ 0<c\le\lambda^2/(4M^4)\) set
\[
 g_\varepsilon=g_E-\frac{g_E(V,\cdot)^2}{D},\quad
 u=c\varepsilon\left((\varepsilon^2+r^2)^{-1/2}-E^{-1/2}\right).
\]
Then \(e^{2u}g_\varepsilon\) is smooth, invariant under both rotations, has positive Ricci curvature and the same boundary metric \(\gamma\) as \(g_\varepsilon\). Its outward second form, with sign positive for Euclidean spheres, satisfies
\[
 II\ge r^{-1}\gamma_H+\frac{c\varepsilon}{2^{3/2}r^2}\gamma ,
\]
where \(\gamma_H\) equals \(\gamma\) on the tangential complement to \(V\) and kills \(V\).

## Why it works

PROVED · The quotient by the diagonal circle on the ball times a circle of radius \(\varepsilon\) gives \(g_\varepsilon\). The submersion computation gives a lower Ricci bound \(3\lambda^2 D^{-2}\operatorname{diag}(\varepsilon^2,D,D,\varepsilon^2)\) in a radial, two horizontal, orbit orthonormal frame. The initial boundary second form dominates \(r^{-1}\gamma_H\).

CHECKED · The Hessian entries of \(u\) are \(u'',u'/s,u'/s,\varepsilon^2u'/(sD)\). The potentially large terms cancel in
\[
 u''+2u'/s=3c\varepsilon^3/E^{5/2}.
\]
Since \(D\ge E\), this yields \(\Delta u\le4c\varepsilon^2/E^2\) and \(|du|^2\le c^2\varepsilon^2/E^2\). The conformal Ricci change is \(-2\mathrm{Hess}\,u+2du^2-(\Delta u+2|du|^2)g_\varepsilon\). Its losses are at most \((6c+2c^2)\varepsilon^2/E^2\) in the weak directions and \((6c+2c^2)/E\) horizontally. Now \(D\le M^2 E\) and \(6c+2c^2<3\lambda^2/M^4\). For fixed \(\varepsilon\) the positive lower bound extends to \(s=0\). The conformal boundary gain is \(u'(r)\gamma=c\varepsilon r(\varepsilon^2+r^2)^{-3/2}\gamma\).

## Limits

The weak Ricci margin degenerates away from the origin as \(\varepsilon\to0\). Vanishing weights break the estimate. In the paper the exterior loses only \(O(\varepsilon^{3/2})\) after matching the horizontal term, so the summed second forms are positive. CITED · Smoothing across that boundary needs a separate gluing result.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — A local model for singular orbits might help a quotient construction. At a fixed nonzero radius the available lower bound in weak directions vanishes quadratically, and no uniform transfer estimate follows. No direct use identified.
