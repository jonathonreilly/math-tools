---
name: Uniform one-sided ordering outside countably many contact graphs
does: Control contacts of two path families even for a singular coupling of their marked points.
use_when: A product-almost-everywhere comparison cannot be applied to curves selected to meet.
kind: local-to-global
field: Planar conservation laws
status: proved
checked: Codex checked the thin strip bound, support upgrade and countable envelope argument
source: https://arxiv.org/pdf/2612.40268v1 Lemma 3.3 pp. 13–14, application pp. 15–16
found: 2026-12-26
---

## Statement

PROVED · Path-space form of Lemma 3.3. Take finite Borel measures on two families \(H,E\) of \(V\)-Lipschitz scalar graphs on bounded time intervals. Use a separable metric path space where interior evaluation is continuous and having an interval strictly inside the lifetime is open (ordinary uniform topology works for a common interval). In each family assume bounded occupation density, i.e.
\[
 \int\!\int_{I_\gamma} F(t,y_\gamma(t))\,dt\,d\omega(\gamma)
 \le C\iint F(t,y)\,dy\,dt
\]
for every nonnegative Borel \(F\). For one bounded Borel field \(b\), assume \(y'_H\le b(t,y_H)\), \(y'_E\ge b(t,y_E)\) almost everywhere. There are separate full-measure families and a countable union \(G\) of finite-length Lipschitz graphs such that **every** pair from them meeting at a common interior point \((t,y)\notin G\) has \(y_H(u)\ge y_E(u)\) at every earlier common interior time.

## Why it works

CHECKED · Fix a typical \(H\) path. At almost every time its value is a spatial Lebesgue point of \(b\) by occupation. If \(d=y_E-y_H\) crosses from positive to negative on a compact rational interval, truncation forces
\(\liminf_{\delta\downarrow0}\delta^{-1}\int_{0<d<\delta}(-d')_+\,dt\ge1\).
The average over \(E\) is bounded before passage to the limit by \(C\) times the time integral of the one-sided mean oscillation of \(b\) about \(y_H\), tending to zero. Fatou excludes strict crossings. Strict crossing is open, so the **same support** of \(E\) excludes them for every such \(H\).

For rational \(r<R\) and rational \(c\), envelope all retained \(H\) graphs covering \([r,R]\) with \(y_H(r)<c\) by their pointwise supremum. It is Lipschitz. Every retained \(E\) starting above \(c\) stays above that envelope. A later meeting after strict separation lies on it. Take countably many triples.

## Limits

To discard contacts the projected mark measure must give zero mass to finite-length graphs. The paper separately proves opposite strict backward chord inequalities at many marks using angular variation. I did not verify the full kinetic decomposition. No ordering follows for vector-valued transverse positions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use in four-dimensional link space. Test any scalar reduction for bounded occupation of both families and the same drift at a contact. Concentration on a single preferred trajectory violates the former.
