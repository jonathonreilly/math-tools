---
name: Exact tangent transport for exterior supports
does: Pass a level-set curvature inequality through plateaus and then to small distance neighborhoods at additive cost.
use_when: A semicontinuous limit has nonsmooth level sets and touching surfaces of unbounded curvature.
kind: local-to-global
field: Viscosity solutions and geometric analysis
status: proved
checked: Codex checked the shifted threshold, short Jacobi estimate and normalized Hessian trace by hand.
source: OpenAI math [260.12 §§3, 5 and 9, parallel sets, closed sublevels and exact transport](https://github.com/openai/math/blob/25d68c071b/preprints/Boundary-graph-deformations-for-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On an open set of a smooth Riemannian manifold in dimension 3 or 4 with smooth symmetric $Q$, put
\[
 E_Q(\phi)=\operatorname{tr}_{\ker d\phi}\big(\nabla^2\phi/|d\phi|+Q\big)
 \quad(d\phi\ne0).
\]
Let $u$ be finite lower semicontinuous, $k<k'$. Suppose every smooth test touching $u$ from below at $x$ with $u(x)<k'$ and nonzero gradient has $E_Q\le c$. Then every smooth exterior support of $D=\{u\le k\}$ has $E_Q\le c$. This means every regular level $\phi=0$ at a frontier point with $\phi\le0$ on $D$ locally, oriented toward increasing $\phi$.

Independently, let $D$ be closed with frontier in a compact interior region and satisfying this exterior support bound. For small $z>0$ every exterior support of $\{\operatorname{dist}_g(\cdot,D)\le z\}$ has $E_Q\le c+Cz$, with constants from the compact ambient geometry and $Q$ alone.

## Why it works

**PROVED** Use $S_j(s)=(1+\exp[-j^2(s-k-1/j)])^{-1}$. Its composition with $u$ has lower relaxed limit $\mathbf1_{D^c}$. Make the contact strict by subtracting a fourth power of distance. Minimize $S_j(u)-\phi$ locally and invert $S_j$ on the shifted test. At the minimizing points $S_j(u)\to0$, so $u\le k+1/j<k'$. Increasing composition preserves the normalized tangential trace because the outer second derivative multiplies $d\phi\otimes d\phi$.

For a contact at distance $z$, take the minimizing geodesic from a nearest point $x$ and write $P$ for parallel transport. Solve the Jacobi equation with endpoints $X,PX$. Choose a unit field $V$ with initial direction the geodesic tangent and derivative in direction $X$ equal to the initial Jacobi derivative. Then $F(y)=\exp_y(zV(y))$ moves $D$ into its thickening and $dF_x=P$ exactly.

**CHECKED** In a parallel frame the zero-endpoint Green operator for the second derivative has sup norm at most $z^2/8$. This gives $J=X+O(z^2)|X|$ and $J'(0)=O(z)|X|$ in that frame. The tangent component is constant, so normalization preserves the prescribed first jet. A bounded second jet gives $\nabla dF=O(z)$. Pullback of the support produces the identical tangential Hessian plus $d\phi(\nabla dF)$, which after division costs only $O(z)$.

## Limits

**CHECKED** Centering the sigmoid exactly at $k$ gives $1/2$ on a constant plateau. A differential merely close to isometric leaves an uncontrolled curvature factor. A strict gap in the threshold is needed in this argument. I did not check the later existence of smooth trapped enclosures.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct level-set application. For an attempted transport of link tests, check second derivatives on arbitrarily high representations. Any metric mismatch multiplying that Hessian has no frequency-uniform estimate from this argument.
- **ARGUED** Weak formulations of horizon flows (2026-12-28) — Test a constant-height annulus before regularizing a jump. The closed-sublevel step covers such plateaus.
