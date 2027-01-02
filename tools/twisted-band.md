---
name: A Dirichlet band bound with a charged curvature term
does: Convert nonzero integral flux on opposite boundary components into an upper bound for a scalar Dirichlet eigenvalue.
use_when: Small curvature is unavailable but the exact cost of a topologically nontrivial twist is controlled.
kind: bound
field: Spin geometry
status: proved
checked: Codex checked the tangent cutoff, weighted spin inequality and coefficient arithmetic. Boundary index input cited.
source: https://arxiv.org/pdf/2612.37272 Theorem B and §2, Lemma 2.1, PDF pp. 2 and 5–7
found: 2026-12-29
---

## Statement

PROVED. On a compact oriented Riemannian three-manifold $V$ with smooth boundary partitioned into two nonempty unions $\partial_-V,\partial_+V$ of components at distance $w$, let $\alpha$ be a smooth closed real two-form with integral periods and nonzero integral over $\partial_+V$ in its boundary orientation. For the lowest Dirichlet eigenvalue,
\[
 \lambda_1^D(-\Delta+\operatorname{scal}-8\pi|\alpha|)
 \le\frac{14\pi^2}{5w^2}.
\]
In particular $\lambda_1^D(-\Delta+\operatorname{scal})\le14\pi^2/(5w^2)+8\pi\|\alpha\|_\infty$.

## Why it works

Choose a line connection with curvature $-2\pi i\alpha$. CITED · The boundary index theorem supplies a kernel for the doubled Dirac operator with a Lipschitz mass times an anticommuting involution and opposite local boundary signs. If the compact-support squared Dirac quotient had infimum $\mu>\pi^2/w^2$, take $\pi/w<k<\sqrt\mu$. Use a signed 1-Lipschitz distance coordinate with boundary values $\pm w/2$. Truncate $k\tan(kt)$ just before its poles at $\pm\pi/(2k)$, keeping it constant outside. The squared equation costs at most $k^2$ in the middle. Localize with cosine and sine of a fixed angle which starts turning beyond the poles and reaches $\pi/2$ before the boundary. The constant outer mass squared can exceed the angle-gradient cost. This contradicts the nonzero kernel.

CHECKED. In dimension three the curvature action has norm $2\pi|\alpha|$. With the first axis along $\nabla|s|$, weighted Cauchy gives $|Ds|^2\le(1/3+1/4+1/4)(4|\nabla s|^2-|\nabla|s||^2)$. Insert in Lichnerowicz to get $4-6/5=14/5$ times the squared quotient.

## Limits

The charge is integral and the theorem is dimension specific. I did not rebuild the boundary index theorem or audit sharp examples. The sign gives an upper constraint on a spectral bottom.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct gap lower bound. A putative auxiliary three-dimensional band must have a nonzero boundary Chern number. A traceless SU(2) curvature gives zero on the determinant line. Stop there unless another integral class is constructed.
