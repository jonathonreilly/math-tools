---
name: Auxiliary points in performance estimation
does: Tightens a finite worst-case bound without changing the algorithm or adding oracle calls.
use_when: Pairwise inequalities on a trajectory ignore consistency at intermediate convex combinations.
kind: bound
field: Convex optimization
status: proved
checked: CHECKED by Codex, constraint reduction, orientation and projection by hand
source: https://arxiv.org/pdf/2612.33445v1#page=14 (§4.1, equations (16)–(17), pp. 14–15)
found: 2026-12-22
---

## Statement

PROVED. On a compact convex set $C\subset\mathbb R^d$ suppose $f$ is differentiable convex and has intrinsic curvature at most $\kappa>0$, meaning
$$f(x)-f(z)-\nabla f(z)\cdot(x-z)\ge\frac1{2\kappa}\sup_{u,v\in C}[(u-v)\cdot(\nabla f(x)-\nabla f(z))]^2$$
for all $x,z\in C$. A finite trajectory has atoms $y_k\in C$ (include an optimizer), iterates in their convex hull, and linear minimizations $y_i\in\arg\min_{y\in C} v_i\cdot y$. Adjoin fixed convex combinations of the atoms as additional $x_i$ for the **analysis**. Introduce values $f_i$ and gradients $g_i$ there too. Impose for every ordered pair
$$T_{ij}\ge y_k\cdot(g_i-g_j)\quad(\text{all }k),\qquad
2\kappa[f_i-f_j-g_j\cdot(x_i-x_j)]\ge(T_{ij}+T_{ji})^2.$$
Keep original algorithm constraints, including $v_i\cdot(y_i-y_k)\le0$ for actual minimizations, and any initial gap bound. The supremum of the original output gap over these data upper bounds the true worst case and cannot increase upon adding points.

## Why it works

CHECKED. Substitute the actual values for every real trajectory and choose $T_{ij}$ to be the maximum. The sum of opposed maxima is the range, nonnegative, and is the smallest feasible sum. This replaces all pairs of atoms by one sweep per directed pair. Forgetting extra variables preserves old constraints. The resulting bound can exclude spurious trajectories without requiring a full interpolation theorem.

## Limits

The finite conditions are necessary. No converse or strict improvement in general. I did not replay the rational notebook supporting the paper's two-step constant. Its unrestricted optimality conjecture is unnecessary here.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED, failed for convexity in the coupling alone. At volume $V$ take $Z=((1+e^{-12\beta})/2)^V+((1-e^{-12\beta})/2)^V$. This positive sum of exponentials after binomial expansion obeys all tangent inequalities for $\log Z$. When $Ve^{-12\beta}\to0$, the two powers have ratio tending to one and $16\log Z(V)-\log Z(16V)\to15\log 2$. ARGUED, open for auxiliary rectangles instead. Inserting the half-time trace bounds the discarded square mass of sorted transfer weights $u_i$ by $(\sum_i u_i)^2/(4k)$ after the first $k$ terms. A large enough near-degenerate leading sector still defeats this route.
