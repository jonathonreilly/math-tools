---
name: Eliminating a square error with local gradient choices
does: Remove a weighted distance-to-gradient penalty from an inequality linear in the test weight.
use_when: A global vector field need not be exact but the potential can be chosen afresh for every localized test.
kind: local-to-global
field: Metric geometry and optimal transport
status: proved
checked: CHECKED by Codex by proving the finite partition estimate and testing a field with nonzero circulation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Giglis-distributional-curvature-characterization-of-Alexandrov-spaces-September-24-2026/main.pdf §3.5, localized gradient choices (forward.tex, line 913 onward)
found: 2026-12-22
---

## Statement

PROVED. On a full-support finite-dimensional $\mathrm{RCD}(K,N)$ space $(X,d,m)$ let $f\ge0$ be compactly supported Lipschitz and $V_1,\dots,V_k\in L^2(TX)$. For every $\eta>0$ there are finitely many Lipschitz $\alpha_l\ge0$ with $\sum_l\alpha_l=1$ and $q_{rl}\in W^{1,2}(X)$ such that
$$
 \sum_{r,l}\int f\alpha_l|\nabla q_{rl}-V_r|^2\,dm <\eta.
$$
Thus if a linear functional $B$ on compactly supported Lipschitz tests satisfies $B(f)\ge -C\sum_r\int f|\nabla q_r-V_r|^2 dm$ for every such nonnegative $f$ and every tuple of potentials, with fixed finite $C\ge0$, then $B(f)\ge0$. The same proof works on a smooth compact Riemannian manifold.

## Why it works

CITED. Gradients generate the tangent module with bounded measurable coefficients. Approximate coefficients by simple functions, refine all their level sets together, and combine each constant linear combination into one gradient per piece. Spend $\eta/2$ here. Choose disjoint compact cores inside the pieces so the omitted set has measure below $\eta/2$ for the finite density $f(1+\sum_{r,l}|\nabla q_{rl}-V_r|^2)$. Use disjoint Lipschitz bumps equal to one there and add the leftover to one bump.

CHECKED. Off the cores the sum of the new errors is bounded by that density. Apply the inequality to $f\alpha_l$ separately. Summing the left sides gives $B(f)$ exactly, even if it differentiates $f$. On a circle the unit tangent field has positive squared distance from every single periodic gradient by zero circulation of derivatives. Two overlapping arcs with locally linear potentials suffice for the localized version.

## Limits

No control of the Lipschitz constants. Any error involving $|\nabla\alpha_l|$ or dependence of $C$ on the choice of test can spoil the argument. The source uses $V_{AB}=-\nabla_A(B-A)$ after a fourth-order transport expansion. I did not check that expansion.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as an auxiliary test. On a finite product of link groups try this on a conditional integration-by-parts inequality for a gauge-invariant observable. Localize the weight only after isolating the square. Kill the proposal if the available estimate is only for the constant weight, imposes a single global potential, or charges a squared derivative of the cutoff. Even success would require a separate Wilson-specific gain.
