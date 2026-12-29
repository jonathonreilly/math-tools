---
name: Vertical flux compensation in a Hardy inequality
does: Retain an inverse-square barrier across a bulk–cylinder join without imposing zero trace.
use_when: Integration by parts gives an adverse interface flux and a free product direction is available on the other side.
kind: bound
field: Geometric analysis
status: proved
checked: CHECKED by Codex by square completion, including the outward normal at the cylinder base. The singular-chart compactness proof was not audited.
source: [Shell profile](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-local.tex#L178-L267) · [Plane and cylinder estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-local.tex#L495-L613)
found: 2026-12-22
---

## Statement

PROVED · Local form used inside the shielding argument. Let a smooth weighted domain $\Omega$ have regular boundary $S$ with matching induced weight, joined to $S\times[0,\infty)$ with product density. Use compactly supported smooth tests on the pieces with matching traces, away from other boundaries and singularities. Suppose on their support a smooth $\zeta>0$ and its restriction to $S$ satisfy
$$
(\mathrm{div}_\omega A_b-|A_b|^2)\zeta^2\ge4.9,\quad
(\mathrm{div}_{S,\omega} A_s-|A_s|^2)\zeta^2\ge5.9,\quad
\zeta|A_b|\le\sqrt{1.005}\ \text{on }S,
$$
where $A_b=\nabla\log\zeta,\ A_s=2\nabla_S\log\zeta$, and weighted divergence is $\omega^{-1}\mathrm{div}(\omega A)$. Extend $\zeta$ constantly up the cylinder. Then
$$
0.8\int_\Omega|\nabla v|^2+1.7\int_{\rm cyl}|\nabla v|^2
\ge3.8\int_{\rm joined} v^2/\zeta^2
$$
in the corresponding weighted measures.

## Why it works

Use $A_s+\beta\zeta^{-1}\partial_t$ in the cylinder with $\beta=(0.8/1.7)\sqrt{1.005}$. In $\int|\nabla v+Av|^2\ge0$ the lower bound includes $-\int_{\partial}A\cdot\nu\,v^2$. The cylinder normal is $-\partial_t$, so its term cancels the worst bulk flux. The new component costs only $\beta^2/\zeta^2$ inside. Both $0.8(4.9)$ and $1.7(5.9-\beta^2)$ exceed 3.8.

For $\zeta^2=\mathrm{dist}(\cdot,L)^2+\alpha^2\epsilon^2$ with a flat codimension-eight plane, the Hessian of $\zeta^2/2$ has trace 8 and tangential trace at least 7. With coefficient $d=1,2$ the Euclidean leading constants are $8-3=5$ and $14-8=6$. Lower-order errors need separate control. The paper forces a shell at distance $\delta$ via $u=y(\log(e^{5\pi}\epsilon/\delta))/\delta$, $y'=0.29y^2-y+1$ from negative to positive infinity. Completing the square gives transit time $5\pi$ and $2|\nabla u|\le0.58u^2+2/\delta^2$. This explains the need for inverse-square payment.

## Limits

Coinciding traces and the product density are essential to the sign and zero vertical divergence. The flat trace computation does not by itself prove the two divergence hypotheses on a curved wall.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. A proposed excision of bad fields must first exhibit such a product normal direction and a seam measure matching the actual integration law.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Obtained a weighted inverse estimate and a local divergence lift at the sampled connection. Outcome: PROVED (253)–(254). Four transverse coordinates control the singular set. This inverse acts on adjoint color, and a scalar can survive the contraction. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
