---
name: Differentiating least full area through ties and contact
does: Compute the directional derivative over every minimizing enclosure including contact with an obstacle.
use_when: A geometric optimum can jump between singular surfaces and contact must remain in its first variation.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: Codex checked the two derivative inequalities and the effect of ties. BV regularity and smooth recovery were not independently verified.
source: OpenAI math [260.11 §3, one-sided derivative of the enclosure value](https://github.com/openai/math/blob/25d68c071b/preprints/Equality-and-rigidity-in-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $(X,g)$ be smooth, connected, orientable and complete including its nonempty compact smooth boundary $B$, dimension $n\ge3$, with one Euclidean end and $g-\delta=O_2(r^{-q})$, $q>0$. Count the entire compact smooth two-sided embedded boundary of a connected closed outer domain containing the tail, interior in $\operatorname{int}X$, including coincidence with $B$. Let $a(g)$ be the infimum of these areas.

Attach a compact smooth filling $O$ behind $B$. Minimize full perimeter over bounded finite-perimeter sets containing $O$ almost everywhere. The value is $a(g)$ and the minimizing family $\mathcal T(g)$ is compact modulo null sets in $L^1$. For a smooth family $g_t$ through $g$, smoothly extended across $B$, uniformly comparable to $g$ with uniformly bounded first two parameter derivatives relative to $g$, assume uniform $O_2(r^{-q_*})$ decay to Euclidean for some $q_*>0$ (each spatial derivative gains a power). Then
\[
 \partial_{0+}a(g_t)=\min_{E\in\mathcal T(g)}
 L_E(\dot g_0),\qquad L_E(h)=\tfrac12\int_{\partial^*E}\operatorname{tr}_{T\partial^*E}h\,dA_g.
\]

## Why it works

**PROVED** Sphere barriers confine minimizers. Recover smooth cuts by approximation outside the obstacle. Perimeter comparison makes subsequential $L^1$ convergence of moving minimizers strict in BV, meaning total perimeters converge too. **CITED** Reshetnyak continuity applied to localized unit normals then passes the tangent-plane integrals, including at the old boundary.

**CHECKED** Testing any old minimizer bounds the upper slope by its $L_E$. Testing a new minimizer $E_t$ gives lower slope at least $L_{E_t}-O(t)$ since $P_g(E_t)\ge a(g)$ and the Taylor remainder is $O(t^2)P_g(E_t)$. Compactness gives the reverse bound. Reversing $h$ yields a maximum for the left derivative.

## Limits

**ARGUED** A single selected cut can give the wrong slope. Even $\min(1+t,1-t)$ has different one-sided slopes. Weak convergence without perimeter convergence may lose the plane information.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct application to a positive-temperature log partition function. A proposed minimum over sectors must first control entropy. Two equal contributions already add $\log 2$ to a single-sector log weight.
- **ARGUED** General Penrose rigidity (2026-12-28) — Test every maximizing direction against all minimizers before inferring a stationary equation for one surface.
