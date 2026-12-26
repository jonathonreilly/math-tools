---
name: A single dual potential built from unequal Voronoi sectors
does: Replaces a nonlocal logarithmic energy by local sector terms plus an exact nonnegative square.
use_when: Cellwise optimizers have incompatible normal derivatives but their boundary values can be matched.
kind: local-to-global
field: Potential theory
status: proved
checked: CHECKED by Codex · trace matching, the puncture counterterm and the angular square by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Triangular-minimality-for-planar-Coulomb-renormalized-energy-September-23-2026/paper.pdf §4, gluing and dual identity, §5, regular hexagon and sector integral
found: 2026-12-22
---

## Statement

**PROVED.** On a flat two-torus of area $N$ with $N$ distinct sites let $-\Delta h=2\pi(\sum\delta_p-1)$ with zero mean. Suppose the lifted periodic Voronoi cells are bounded polygons with finitely many sectors per period and edge distances $d\ge d_0>0$. In each sector let $-\alpha\le\varphi\le\beta$ about the edge normal, $|\alpha|,|\beta|<\pi/2$, $\theta=\alpha+\beta>0$, $0<r\le t=d\sec\varphi$. Use the same functions on every sector.
$$H=B(r)+\sum_i (r/t)^{k_i}D_i(t).$$
Take integers $k_i\ge6$, $B,D_i\in C^1(0,\infty)$, $B=-\log r+O(r^2)$, $B'=-1/r+O(r)$ at zero. Require $\sum_i\sup_{[d_0,T]}((1+k_i)|D_i|+t|D_i'|)<\infty$ for every finite $T>d_0$. Let $I_S$ be the limit of $\int_{S,r>\eta}|\nabla H|^2+\theta\log\eta$ as $\eta\downarrow0$, and $J(S)=-2\pi\int_S H-I_S/2$. Then
$$\lim_{\eta\downarrow0}\left(\tfrac12\int_{\mathrm{outside\ holes}}|\nabla h|^2+\pi N\log\eta\right)
=\sum_S J(S)+\tfrac12\int|\nabla(h-H)|^2.$$

## Why it works

**CHECKED.** On an edge $t=r$ is identical from the two sites. On a common ray $t$ is the distance to the shared vertex. Thus function traces match and weak gradients are sector gradients. At a hole $H=-\log\eta+O(\eta^2)$ and $\partial_n h=1/\eta+O(1)$ with the outward normal to the punctured domain. The cross integral is $-2\pi\int H-2\pi N\log\eta+o(1)$. Completing the square gives the identity. A regular term $c_p$ added to $H$ at a pole contributes $+2\pi c_p$ to the right side.

**PROVED.** To make the square vanish on the regular hexagon use its Green expansion. For one mode $c r^{6m}\cos(6m\varphi)$ use the baseline $(-1)^mc r^{6m}$ on vertex rays. For apothem $p$ use edge value $V(t)=c\operatorname{Re}(p+i\sqrt{t^2-p^2})^{6m}$ and set $D(t)=V(t)-(-1)^mc t^{6m}$. The sector formula recovers the mode exactly. Continue the profiles outside the reference radii. For any such trial, $H_\varphi=\tan\varphi\sum_i(r/t)^{k_i}(tD_i'-k_iD_i)$, so the angular cost per angle is $\tfrac12\tan^2\varphi\int_0^1(\sum_i v^{k_i}(tD_i'-k_iD_i))^2\,dv/v$.

## Limits

**ARGUED.** Matching traces does not supply the scalar inequalities on arbitrary sectors. The manuscript continues the modes, bounds the omitted terms and checks the resulting primitive by intervals. I did not replay the compiled grid or verify all continuations. The identity is for a scalar linear Poisson equation.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct transfer. A patching argument for connections would need compatible transition data and a bound for the nonlinear curvature term before any exact square could be used.
- ARGUED (2026-12-22) · Untested. Crystallization of other planar Green energies and quantitative stability. The square records the error left after a calibrated lower bound.
