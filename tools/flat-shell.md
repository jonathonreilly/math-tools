---
name: Translation invariance from a vanishing negative log Hessian
does: Identify local limits of marked level measures by differentiating twice only along directions preserving the marks.
use_when: First derivatives cost too much but failures can be isolated where a change of variables is constant.
kind: rigidity
field: Spectral theory of disordered media
status: conditional
checked: Codex checked the distributional implication, column Jacobian and dimension dependence
source: https://hexagonmath.org/2612.05875v1 §3.4–3.5, translation and limiting marked volumes
found: 2026-12-22
---

## Statement

PROVED reduction. Let positive measures $\nu_n$ on $\mathbb R$ be sums of pushforwards of $B W\,dq$ by affine functions $D$ on finite-dimensional charts, with nonnegative $B,W$. In each chart choose a constant direction $f$ preserving $B$ and satisfying $\partial_fD\in\{0,\pm1\}$. Suppose $W$ is twice differentiable on its positive domain, integration by parts twice is valid with no boundary terms, and sums converge there (or use cutoffs with vanishing errors). Assume for each compact interval $I$
\[
 \sum\int_{D\in I} BW\big(1_{\partial_fD=0}
             +(\partial_f^2\log W)_-\big)\,dq\longrightarrow0.
\]
If $\nu_n\to\nu$ vaguely with $\sup_s\nu([s,s+1])<\infty$, then $\nu=c\,dx$. An iterated limit with vanishing errors after taking the measure limit suffices.

## Why it works

CHECKED. For nonnegative smooth compactly supported $\psi$, transfer two derivatives of $\psi(D)$ from active charts. The omitted score square in $\partial_f^2 W/W$ is positive. Inactive charts cost at most $\|\psi''\|_\infty$ times their local mass. Thus $\nu''\ge0$. Every positive test mollification is bounded and convex on the whole line, hence constant. Approximate identities finish.

PROVED application. For the resolvent column $u=(H-E)^{-1}\delta_0$ split signs, use $q_x=\log|u_x|$, $D=-q_y-T$. The inverse potentials are $E+1_{x=0}/u_x-\sum_{a\sim x}u_a/u_x$. Differentiating gives Jacobian $-\mathrm{diag}(1/u)(H-E)\mathrm{diag}(u)$. Smooth random labels freeze the direction on components incident to bad sites. The label probabilities are part of $W$. Between radii $R^{1/4}$ and $R$, the clipped logarithmic direction costs order $1/\log R$ in planar Dirichlet energy.

## Limits

This gives flatness only. Long interval averages and endpoint redraws fix the constant. I did not verify the tilted cluster estimates or all boundary terms.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Failed for direct four-dimensional radial use. The same profile costs order $R^2/\log^2 R$ by integrating $r^3/(r\log R)^2$. A genuinely two-dimensional defect with uniform transverse bounds would be needed for this implementation.
