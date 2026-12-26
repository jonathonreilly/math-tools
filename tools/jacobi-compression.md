---
name: First-mode deficit for a Jacobi determinant
does: Extract a quadratic volume loss from a sine-weighted traceless matrix average along a ray.
use_when: A positive second-variation operator has fixed trace in each frequency block and a small anisotropic part.
kind: comparison
field: Comparison geometry
status: proved
checked: Codex checked the Schur and cubic bounds including the post-conjugate cutoff. Geodesic averaging was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Zero-Plane-Rigidity-for-Einstein-Four-Manifolds-October-4-2026/einstein-boundary.pdf §4, discrete determinant and upper radial comparison and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positively-curved-Einstein-four-manifolds-September-23-2026/paper.pdf §4, upper radial comparison
found: 2026-12-22
---

## Statement

**PROVED.** Let $\mathcal R(s)$ be a smooth real symmetric $3\times3$ matrix on $[0,t]$, $0\preceq\mathcal R\preceq3I$, $\operatorname{tr}\mathcal R=3$, $0<t<\pi$. Solve $J''=-\mathcal R J$, $J(0)=0,J'(0)=I$. Use $D_c=\det J(t)$ before its first positive zero and $D_c=0$ from that zero on. Define
\[
 B=\frac2t\int_0^t(\mathcal R(s)-I)\sin^2(\pi s/t)\,ds,\qquad
 b=t^2/(\pi^2-t^2).
\]
Before the zero, $I-bB\succeq0$ and $D_c\le\sin^3t\det(I-bB)$. Throughout,
\[
 1-D_c/\sin^3t\ge \tfrac16\min\{1,b^2\max(1,3-b)\}\|B\|_{HS}^2 .
\]

## Why it works

**PROVED.** For mesh $a=t/N$, form the Dirichlet block tridiagonal matrix with diagonal $2I-a^2\mathcal R(ia)$ and neighbors $-I$. Its determinant equals $\det Y_N$ by elimination, where $Y_0=0,Y_1=I$ and $Y_{i+1}=(2I-a^2\mathcal R_i)Y_i-Y_{i-1}$. The identity extends by continuity and $aY_N\to J(t)$. Before the first zero the pivots $Y_{i+1}Y_i^{-1}$ are positive for fine meshes by convergence away from zero and $Y_i/i=I+O((ia)^2)$ near zero.

Normalize by congruence with the inverse square root of the constant $I$ curvature model. Each diagonal sine block has trace three. The Schur complement of the first block is bounded above by the remaining principal matrix, of determinant at most one by arithmetic–geometric mean. The first block tends to $I-bB$.

**CHECKED.** For traceless $B$ the loss is $b^2\|B\|^2/2+b^3\det B$. In the unfavorable case the eigenvalues are $-r,u,v$, $u+v=r$, $u,v>0$. Then $\|B\|^2-6uv=2(u-v)^2\ge0$, $r\le1$, $br\le2$. Substitute both bounds. After the cutoff use $\|B\|^2\le6$ from the eigenvalue interval $[-1,2]$ and zero trace.

## Limits

**CHECKED.** Oscillations with $B=0$ are invisible. The determinant after a conjugate point cannot simply be retained with its sign.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For a gauge-fixed quadratic comparison test whether every complementary frequency block has normalized trace at most its dimension. A zero mode, an uncontrolled gauge determinant or a volume-sized trace surplus kills this application. The direction of the bound also requires a separate lower estimate on the doubled box.
