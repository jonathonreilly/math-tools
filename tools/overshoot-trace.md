---
name: Absorbing a singular boundary entropy by the overshoot
does: Convert a bulk penalty and exterior curvature into an arbitrarily small relative boundary cost.
use_when: The entropy derivative is bounded after weighting only inside a regularized interval.
kind: bound
field: Degenerate bulk and surface diffusion
status: proved
checked: Codex checked both powers of epsilon and the absorption by hand.
source: https://arxiv.org/pdf/2612.37217 §4.1, (79)–(80) and following argument, pp. 24–25
found: 2026-12-29
---

## Statement

PROVED (isolated estimate). On a bounded Lipschitz domain $V$, let $u\in H^1(V)$, $0<\epsilon<1/2$, $I=[\epsilon,1-\epsilon]$, $v=\operatorname{dist}(u,I)$. Suppose $\|v\|_2^2\le A\epsilon$ and $G=\int_V h(u)|\nabla u|^2<\infty$ with $h\ge0$ everywhere and $h\ge b/\epsilon$ off $I$, $b>0$. On $I$ let $m>0$, $m|\Psi'|^2\le B$ and $m\ge c\epsilon$ at the endpoints, $c>0$. Extend $m$ constantly on each exterior ray and $\Psi'$ continuously with slope $1/m$ there. For any $\delta>0$ and measurable boundary piece $M$,
\[
 \int_M m(u)|\Psi'(u)|^2\le \delta G+C_\delta
\]
using trace values. Constants depend only on $A,B,b,c,V,\delta$.

## Why it works

CHECKED. The extension costs at most $2B+2v^2/(c\epsilon)$. Only the excursion set contributes to $\nabla v$, so $\|\nabla v\|_2^2\le\epsilon G/b$. The multiplicative trace inequality gives $\|\operatorname{Tr}v\|_2^2\le C_V\epsilon(A+\sqrt{AG/b})$. Divide first, then absorb the square root by Young. The paper uses this after splitting membrane exchange against the difference of entropy derivatives.

## Limits

A plain bounded bulk gradient instead would leave an $\epsilon^{-1/2}$ loss in this argument. CITED inputs include the trace theorem. I did not check the complete regularized existence and compactness proof.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for a large-field term at a cut. First check whether excess over the chosen threshold has both the small bulk norm and the inverse-scale gradient penalty with constants uniform in the mesh. Compactness of the group does not supply either.
