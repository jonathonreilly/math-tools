---
name: Removing mixed gradients with a spatial primitive
does: Cancel an indefinite profile derivative in a weighted current while protecting its reference flux.
use_when: A profile depends on both position and a scalar state and their derivative product has no sign.
kind: algebraic
field: Geometric partial differential equations
status: proved
checked: Codex recomputed the chain rule including total differentiation of the matrix and checked the zero-state correction.
source: OpenAI math [260.06 §7, primitive correction and total time flux](https://github.com/openai/math/blob/25d68c071b/preprints/The-nonmaximal-anti-de-Sitter-Penrose-Inequality-and-original-data-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Local identity extracted from the profile calculation. On a smooth Riemannian manifold let $t(x)$ be smooth, $m(z,x)>0$ smooth, $G_z=m$, $G_c(x)=G(0,x)$. Let $h>0$, $B$ a symmetric endomorphism field and $V$ a current, all smooth. Evaluate partial spatial derivatives of $G,m$ at $(t(x),x)$, keeping $z$ fixed. Write $u=hm$ and suppose
\[
 u^{-1}\operatorname{div}V=P+4\langle B\nabla_x\log m,\nabla t\rangle.
\]
For $V_*=V-4hB\nabla_xG+4\nabla G_c$ one has
\[
 u^{-1}\operatorname{div}V_*
 =P-\frac4u\{h B:\nabla_x^2G+
 \langle\operatorname{div}(hB),\nabla_xG\rangle-\Delta G_c\}.
\]
The divergence of $hB$ here is total, including its dependence on the solution.

## Why it works

**CHECKED** Differentiate the composed covector $\nabla_xG$. The extra term is $dt\otimes\nabla_xm$, giving exactly the required product after division by $u$. Using the full gradient of $G(t(x),x)$ instead would add $m\,dt$ and introduce second derivatives of $t$. If $t=0$ and $hB=I$ at a point, the correction itself is zero, even if $dt\ne0$.

**PROVED** The application uses $h=\sqrt{1+l^2|df|^2}$, $w=l\nabla f/h$, $B=I-w\otimes w$, $m=e^{2z}l(z,x)$ and $G=\int_{-\infty}^z m$. For $z\le0$ the law $l=\lambda(x)e^{n(x)z}$ gives $G_c=\lambda/(n+2)$. Both spatial gradients vanish in the collar of constant profiles. The graph equation rewrites $\operatorname{div}(hB)$ so residual state derivatives pair with positive squares.

## Limits

**ARGUED** This identity alone supplies no estimate. A rapidly varying $B$ can reintroduce the entire cost. The primitive needs differentiability under the integral. I have not checked the complete end estimates for all four metric fluxes.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Test a seam interpolation with a configuration-dependent profile. Differentiate the weighted Haar current, including the action density. If its drift still requires summing the absolute value of every boundary plaquette, discard it. No controlled interpolation obtained.
