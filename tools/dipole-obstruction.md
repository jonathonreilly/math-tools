---
name: Detecting a quartic obstruction in a quadratic kernel
does: Eliminate local coordinate and conformal freedoms by projecting the second metric variation onto degree two.
use_when: A first-order dipole is invisible to the Hessian and the square of that mode must lie in the tangent space of a symmetry orbit.
kind: rigidity
field: Perturbative geometric analysis
status: proved
checked: Codex eliminated the degree-two generators and checked the terminal uniqueness argument by hand.
source: OpenAI math [260.08 §6, corrected slice, null cut and degree-one obstruction](https://github.com/openai/math/blob/25d68c071b/preprints/A-local-Penrose-inequality-for-conformal-perturbations-of-Schwarzschild-anti-de-Sitter-data-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $g=ds^2+r^2\sigma$ on $[0,\infty)\times S^2$ with unit round $\sigma$, $m>0$, $r(0)$ the positive root of $1+r^2-2m/r=0$ and $N=r'=\sqrt{1+r^2-2m/r}>0$ in the interior. Put $B=\operatorname{Ric}_g+3g$. Suppose smooth $v=v_0(s)+V(s)x$ solves $(\Delta_g-3)v=0$, where $x$ is a unit-axis linear coordinate on the sphere and $V=O(r^{-3})$. If on every compact interior radial interval times the sphere there exist smooth $Y,c$ such that
\[
 dv\otimes dv+Bv^2=\mathcal L_Yg+cg,
\]
then $V\equiv0$. The generators can differ between intervals.

## Why it works

**CHECKED** Project onto $P=x^2-1/3$. The identity $dx\otimes dx=\frac12\nabla_\sigma^2P+x^2\sigma$ separates the degree-two longitudinal tensor from trace. Radial contributions involving $v_0$ have degree at most one. Write the relevant parts of $Y,c$ as $pP\partial_s+d\nabla_\sigma P$ and $bP$. The Hessian, mixed and angular trace equations give
\[
 d=V^2/(4r^2),\quad p=VV'/2-r^2d'=NV^2/(2r),\quad
 b=(r^{-2}+1+m/r^3)V^2-2Np/r=3mV^2/r^3 .
\]
In $V'^2+(1-2m/r^3)V^2=2p'+b$, substitute $N'=r+m/r^2$ to obtain $(V'-NV/r)^2=6mV^2/r^3$. Hence $z=V/r$ obeys $|z'|\le\sqrt{6m}\,r^{-3/2}|z|$. The factor is integrable at infinity because $r$ grows exponentially. Backward Grönwall from $T\to\infty$ forces $z=0$.

**PROVED** In the application a formal time graph $-\epsilon v+\epsilon^2w$ removes the first tensor variation. Null transport preserves area through degree four, and the normal trace square absorbs the area of the subsequent minimal-surface correction. Vanishing of the resulting quartic integral forces roundness to order two. Modulo a Hessian, the new metric coefficient is the left side above.

## Limits

**CHECKED** Without decay the terminal argument fails. The projection lemma is independent of branch existence. I did not audit the formal spacetime evolution, rounding of the metric jet or the remainder estimates for actual branches. The paper treats a fixed seed, with no uniform neighborhood over seeds.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Test a quadratic-null constant gauge potential by projecting its first nonzero curvature onto the constant two-forms. Commuting Cartan directions kill any claim of strict quartic lifting on the whole kernel. Failed as a uniform coercivity argument, with the explicit flat-holonomy check in coverage.
- **ARGUED** Quantitative Penrose stability near Schwarzschild–anti-de Sitter (2026-12-28) — Separate radial symmetry from genuine dipoles before seeking a uniform fourth-order lower bound. Open.
