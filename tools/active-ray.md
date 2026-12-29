---
name: Annihilating cone multipliers by a rank-one stress
does: Choose a second metric jet so every active energy inequality has vanishing first variation in the limit.
use_when: You have a measure on tied cone constraints and need a compact normal test that works even at zero density.
kind: rigidity
field: Geometric analysis
status: proved
checked: Codex checked trace reversal, first derivatives at zero and cancellation of the transported vector terms.
source: OpenAI math [260.11 §4, compact dust tests](https://github.com/openai/math/blob/25d68c071b/preprints/Equality-and-rigidity-in-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On an open Riemannian $n$-manifold, $n\ge3$, let $g,K$ be smooth with $K$ symmetric, $\tau=\operatorname{tr}_g K$ and
\[
 \mu=(R_g+\tau^2-|K|^2)/2\ge |J|,\qquad J=\operatorname{div}(K-\tau g).
\]
For $s\in C^\infty_c$ and $\delta>0$ take
\[
 D_\delta=J\otimes J/(\mu+\delta),\quad
 T=\operatorname{Ric}+\tau K-2K^2-(R_g+\tau^2-3|K|^2)g/2,\quad
 Q_\delta=D_\delta-T-\frac{\operatorname{tr}(D_\delta-T)}{n-1}g.
\]
Vary $(g,K)$ with derivatives $(h,p)=(2sK,\nabla^2s+sQ_\delta)$, and transport $v$ with derivative $-h^\sharp v/2$. Then the derivative of $\mu+J(v)$ tends uniformly to zero over $|v|\le1,\ \mu+J(v)=0$. This also kills its integral against any fixed locally finite measure on these rays.

## Why it works

**PROVED** Use the Gaussian collar $-dt^2+g+2tK+t^2Q_\delta$ and graphs $t=\epsilon s$. Its Einstein tensor at zero has blocks $\mu,J,D_\delta$. At $\mu>0$ its limit is $\alpha\otimes\alpha/\mu$ with $\alpha=(\mu,J)$. On active rays $\ell=(1,v)$ one has $\alpha(\ell)=0$. Parallel transport of $\ell$ stays future null, so the nonnegative evaluation has zero spatial derivative there. Contracted Bianchi expresses the required normal derivative against $\ell$ by these spatial derivatives.

**CHECKED** The trace of $Q_\delta$ is $-\operatorname{tr}(D_\delta-T)/(n-1)$, giving the required spatial block. At zeros, $d\mu=\nabla J=0$ follows from nonnegativity and domination. The bounds $|D_\delta|\le\mu$, $|\nabla D_\delta|\le2|\nabla J|+|d\mu|$ give uniform $C^1$ convergence on the compact test region by splitting near and away from zeros. Transport leaves $J(\nabla s)+\mu v(s)=0$ since $J=-\mu v^\flat$ on every active ray.

## Limits

**ARGUED** This supplies infinitesimal tests only. Neither feasibility of nearby graphs nor a uniform collar width follows. I did not check the functional-analytic construction of the measure.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use seen. The Wilson free energy has no given active cone multiplier or analogue of this prescribed second jet.
- **ARGUED** Penrose rigidity with matter (2026-12-28) — Try a stress completion consistent with the matter equations. Stop if an imposed spatial block forbids the rank-one limit.
