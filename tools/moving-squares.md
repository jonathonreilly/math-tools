---
name: Finite square covers for trace-free affine motion
does: Approximates a field of ruled segments by finitely many translating squares at its integrated projection cost.
use_when: An affine deformation compresses area in both time directions but individual shears may be large.
kind: local-to-global
field: Convex geometry
status: proved
checked: Codex checked the rounding fixed point, inverse estimate and total collar error
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-cylinder-approximation-of-ruled-sets-September-27-2026/main.pdf §§1–3, A deformed square grid and From affine coverings to a finite family
found: 2026-12-26
---

## Statement

**PROVED.** Let $D\subset\mathbb R^2$ be compact, $V$ a $C^1$ planar field near $D$, $L,h>0$, and $\operatorname{tr}DV=0,\ -L^{-2}<\det DV\le0$ on $D$. For every $\epsilon>0$ there are finitely many closed nondegenerate squares $T_i$ and velocities $g_i$ such that for every $|s|\le L$,
\[
\{p+sV(p):p\in D\}\subset\bigcup_i (T_i+s g_i),\qquad
\sum_i |T_i|J_h(g_i)\le\int_D J_h(V(p))\,dp+\epsilon,
\quad J_h(g)=(1+g_1^2+h^2g_2^2)^{-1/2}.
\]
Under $(s,x,y)\mapsto(s,x,hy)$, sweeping all real $s$ gives cylinders of perpendicular area $h|T_i|J_h(g_i)$ with parallelogram bases.

## Why it works

In an orthonormal basis a trace-free $2\times2$ matrix $A$ has zero diagonal by rotating until $e^TAe=0$. Write off-diagonals $b,c$. At height $s$ the affine center map on the unit grid is $(i+sbj,j+sci)$. To cover $(x,y)$ solve $i=R(x-sbR(y-sci))$, $R(t)=\lfloor t+1/2\rfloor$. **CHECKED** this integer map is nondecreasing and equals $-s^2\det(A)i+O(1)$, with slope in $[0,1)$. Iteration from a sufficiently negative integer fixes a point, giving both errors at most $1/2$.

Use coarse squares of side $\delta$ meeting $D$ and linearize at a point in each intersection. Use fine spacing $\delta^2$ in its adapted basis and affine velocity at each center. The inverse $(I+sA)^{-1}=(I-sA)/(1+s^2\det A)$ is uniformly bounded by compactness. Apply the infinite affine grid to the **actual** point. Thus a center within $O(\delta^2)+o(\delta)$ of the coarse square suffices uniformly. Keep this whole collar. Disjoint fine interiors at height zero cost $\delta^2+o(\delta^2)$ per coarse square. The union of coarse squares lies in a shrinking neighborhood of $D$, so even a positive-area boundary causes no excess in the limit.

## Limits

The uniform inverse estimate degenerates at the excluded determinant endpoint. Positive determinant can enlarge the center lattice covolume and create holes. The conclusion permits different orientations on different coarse squares. The physical weight uses original velocity components.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A local trace-free change of variables preserves no nonabelian spectral information by itself, and the conditioning constant could diverge under cutoff refinement.
