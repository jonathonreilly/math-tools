---
name: Stable subspaces of a singular linear pencil
does: Recover all bounded forward solutions and their bundle invariant without inverting a rank-changing coefficient.
use_when: A transfer recurrence has a singular leading block but no characteristic root on the unit circle.
kind: algebraic
field: Topological band theory
status: proved
checked: CHECKED both block recursions, including the zero block, and the circle deformation.
source: https://arxiv.org/pdf/2612.37172v1 §3, Prop. 3.2, pp. 12–16
found: 2026-12-28
---

## Statement

PROVED. For smooth complex square matrices $W,A$ over a smooth parameter manifold assume $S(z)=zW-A$ invertible for all $|z|=1$ pointwise. Set
$$K=S(1)^{-1}W,\qquad P=\frac1{2\pi i}\oint_{|z|=1} S(z)^{-1}W\,dz$$
counterclockwise. This smooth idempotent projects onto the generalized eigenspaces of $K$ with $\Re\kappa>1/2$, has rank $\operatorname{wind}\det S$ and kills $\ker W$. Its range consists exactly of initial data admitting bounded forward solutions of $W\xi_{j+1}=A\xi_j$. They are unique and exponentially decaying.

For a closed oriented real surface $X$, in the paper's convention the first Chern number of the range equals
$$\frac1{6(2\pi i)^2}\int_{X\times S^1}\operatorname{tr}((S^{-1}dS)^{\wedge3})$$
with product orientation.

## Why it works

CHECKED. Factor off $S(1)$ leaving $I+(z-1)K$. A nonzero eigenvalue gives root $1-1/\kappa$, inside precisely on the right half of the split. The contour indicator is locally constant, so also selects whole Jordan blocks. On the right iterate $I-K^{-1}$ forward. On the left iterate $(K-I)^{-1}K$ backward. Both have spectral radius below one, so boundedness kills the left solution even at zero. The interpolation $(1-s)K+sP$ stays in the respective half-planes. PROVED the winding integral thus reduces to that of $I-P+zP$ by the product identity and homotopy, and the circle integral leaves the projection curvature.

## Limits

Pointwise decay is not a uniform rate over arbitrary parameters. The contour gap must already be available. I did not independently audit the topological sign convention or boundary perturbation proof.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Could eliminate singular auxiliary variables in an exact finite recurrence. A root tending to one on refinement kills a fixed contour argument. No self-contained source of a physical gap seen.
