---
name: Poisson correction of a collapsing circle length
does: Preserve prescribed boundary lengths while making the vertical Ricci term dominate the squared mixed block.
use_when: A nearly constant orbit length gives no strict curvature in one direction and the base has a fixed positive Ricci margin.
kind: construction
field: Riemannian geometry
status: proved
checked: Codex checked the regular bundle case, the Schur cost and the range of correction powers. The orbit-space construction and global gluing are not independently verified.
source: https://arxiv.org/pdf/2612.37486v1 §5, Lemmas 5.3–5.5 and Propositions 5.1–5.2, PDF pp. 16–19
found: 2026-12-29
---

## Statement

PROVED · Regular case of the exterior construction. Fix a compact connected smooth three-dimensional Riemannian base \((B,h)\) with smooth nonempty boundary and \(\mathrm{Ric}_h\ge\mu h\), \(\mu>0\). On a principal circle bundle \(\pi:E\to B\) fix a smooth connection \(\eta\) normalized to one on the circle generator. Fix a smooth strictly positive \(f\) on \(B\). Use \(\Delta=\mathrm{div}\,\nabla\), solve \(\Delta_h\Phi=-1,\ \Phi|_{\partial B}=0\), and put
\[
 m_0=(1+\varepsilon^2 f^{-2})^{-1/2},\quad
 \ell=\varepsilon(m_0+\varepsilon^{3/2}\Phi),\qquad
 g=\pi^*h+(\ell\circ\pi)^2\eta^2.
\]
For all sufficiently small \(\varepsilon>0\), \(g\) has positive Ricci curvature, with generator length \(\varepsilon f/\sqrt{\varepsilon^2+f^2}\) on the boundary. It retains bundle symmetries preserving the data. The paper solves the equation on the smooth total space with unit fibres to handle exceptional orbits.

## Why it works

CITED · Dirichlet existence, uniqueness and the maximum principle give a smooth positive interior solution invariant under the symmetries. The unit-fibre metric has geodesic fibres, so its Laplacian on pullbacks is the base Laplacian.

CHECKED · In a horizontal orthonormal frame with unit vertical vector \(v\), write \(d\eta=\pi^*F\). The curvature formula gives
\[
 \mathrm{Ric}(v,v)=\tfrac{\ell^2}4\sum F_{ij}^2-\Delta\ell/\ell
 \ge (\varepsilon^{3/2}-C\varepsilon^2)/(m_0+\varepsilon^{3/2}\Phi).
\]
Indeed \(m_0-1=O_{C^2}(\varepsilon^2)\). The horizontal errors are quadratic in \(\ell F\) or proportional to \(\mathrm{Hess}\,\ell/\ell\), hence \(O(\varepsilon^{3/2})\). The mixed components, linear in \(\ell\nabla F\) and \(F\nabla\ell\), are bounded by \(C_m\varepsilon\). Once the horizontal block exceeds \(\mu I/2\), the Schur complement loses at most \(6C_m^2\varepsilon^2/\mu\). This leaves strict positivity.

CHECKED · Replacing \(3/2\) by any fixed \(1<p<2\) still beats the squared mixed error and gives \(\partial_\nu\log\ell=O(\varepsilon^p)=o(\varepsilon)\), compatible with an order-\(\varepsilon\) cap gain.

## Limits

The constants depend on the fixed geometry, the inverse minimum of \(f\) and the Dirichlet solution. On a closed base integration forbids this constant forcing. Zeros of the generator need a separate cap.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — A curvature repair in collapsing gauge directions would require an actual boundary or compensating source. Integrating the proposed forcing over a periodic compact configuration space gives zero on the left and negative volume on the right. Failed for the direct transplant.
