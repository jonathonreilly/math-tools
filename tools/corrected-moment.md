---
name: A coercive localized moment for signed critical energy
does: Converts a signed energy moment into a positive annular detector with explicit dissipation and cutoff errors.
use_when: A scaling identity is available but a negative potential spoils moment monotonicity.
kind: multiscale
field: Nonlinear heat flow
status: proved
checked: CHECKED by Codex by integration by parts and coefficient matching. The tangent-flow compactness and neck estimates were not independently proved.
source: https://arxiv.org/pdf/2612.41244 §4, pp. 24–28, (4.10), Lemmas 4.2 and 4.4, applied after Proposition 3.2
found: 2026-12-26
---

## Statement

PROVED (identities, stated here for smooth data). Let \(n>2,\ p=(n+2)/(n-2)\), \(u\) a smooth real solution of \(u_t=\Delta u+|u|^{p-1}u\) on an open space-time cylinder. Let \(\phi\) be smooth with spatial support compactly inside it locally uniformly in time. Put \(r=|x|\), \(e=|\nabla u|^2/2-|u|^{p+1}/(p+1)\), \(a=2/(p-1)\). Integrals are in space. For
\(M_\phi=\frac12\int(r^2e-au^2)\phi\),
\[
 M'_\phi+\tfrac12\int r^2u_t^2\phi=M_{\phi_t}
 +\int \left[(au+x\cdot\nabla u-r^2u_t/2)\nabla u-e x\right]\cdot\nabla\phi .
\]
The **same** quantity satisfies
\[
 4n M_\phi=\int [r^2(|\nabla u|^2+|u|^{p+1})+nu^2]\phi
 -(n-1)\int r^2 u u_t\phi
 +\tfrac{n-1}{2}\int u^2(4x\cdot\nabla\phi+r^2\Delta\phi).
\]

## Why it works

CHECKED. The local balance \(e_t=\operatorname{div}(u_t\nabla u)-u_t^2\) leaves the integral of \(-u_t(x\cdot\nabla u+au)\phi\). Substitute the equation and integrate by parts. The coefficients \(a-(n-2)/2\) and \(n/(p+1)-a\) both vanish. For the second identity add \(n-1\) times the integrated zero
\[
 \int r^2(|u|^{p+1}-|\nabla u|^2-uu_t)\phi+\tfrac12\int u^2\Delta(r^2\phi)=0
\]
to \(4nM_\phi\). Both leading coefficients become one. For \(\phi\ge0\), absorb the mixed term by Young's inequality at cost proportional to \(r^4u_t^2\). A large annular integral now forces a large moment unless a named error is large. Evolve forward from that detection time and compare to a later small moment.

## Limits

The identities require critical homogeneity. Excluding concentration also needs a slowly shrinking scale, a quiet cutoff annulus and dissipation control. The paper obtains the general type I conclusion in dimensions at least seven. The identities alone do not lower that threshold.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. This concerns time evolution of individual fields. Ordinary Yang–Mills heat flow already has positive curvature energy. A proposed stochastic analogue would have to subtract the generator's quadratic variation uniformly at the two volumes. An uncancelled term proportional to link count kills the analogy.
