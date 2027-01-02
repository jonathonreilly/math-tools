---
name: Turning an angle jet into a divergent tangential Hessian
does: Detect arbitrarily strong failure of level convexity from unequal sectional curvatures at one point.
use_when: A normal cross coefficient varies quadratically along a right-angle Dirichlet edge.
kind: counterexample
field: Elliptic PDE and geometry
status: proved
checked: CHECKED the forcing, resonant coefficient and tangent correction by hand.
source: https://arxiv.org/pdf/2612.36275v1#page=3 PDF pp. 3–10, §§2–4, angle and quadrant lemmas and proof of the local theorem
found: 2026-12-28
---

## Statement

**PROVED.** If two tangent planes at a point of a smooth Riemannian manifold of dimension $m\ge3$ have different sectional curvatures, every neighborhood contains a relatively compact smooth strictly convex domain whose positive first Dirichlet eigenfunction $u$ has at a regular point a unit level tangent $V$ with $\operatorname{Hess}\log u(V,V)>A$, for any prescribed $A>0$.

## Why it works

**PROVED.** Choose a unit edge direction $X$ whose Jacobi operator is nonscalar. Rotate two eigendirections by $\pi/4$ and choose signs so the mixed entry is $c>0$. The paper builds concave defining functions $y_1,y_2$ with normal metric $a^{ij}=\langle\nabla y_i,\nabla y_j\rangle$ equal to the identity at the corner, first edge derivative zero and $\partial_{tt}a^{12}=2c$. In the normal quadrant $u=a y_1y_2+O(r^{5/2})$ with $a>0$ by a subharmonic barrier.

**CHECKED.** With the paper's differentiated error bounds, both mixed entries contribute to $\Delta_y u_{tt}=-4ac+O(r^{1/2})$. The first sine coefficient of one is $4/\pi$ and $\Delta(r^2\log r\sin 2\theta)=4\sin 2\theta$. Thus on the bisector $u_{tt}=-(4ac/\pi)r^2\log r+O(r^2)$. Subtract $(u_t/u_r)\partial_r$ from $\partial_t$. The coefficient is $O(r)$, mixed Hessian $O(r)$ and radial Hessian bounded. The edge acceleration costs $O(r^2)$ against the gradient. Divide by $u\sim ar^2/2$ to obtain $-(8c/\pi)\log r+O(1)$. Fix this interior point and exhaust by sublevels of $-\log((b^2-\operatorname{dist}^2)y_1y_2)$ in a small ball of radius $b$.

## Limits

One needs interior derivative convergence after exhaustion and control of twice differentiated edge errors. I did not independently prove the defining-function construction or the edge regularity estimates.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. The periodic theory lacks the Dirichlet edge. Artificial cuts would require proving the effect survives gluing.
