---
name: Weak separation by comparing sums and products
does: Recover a cyclic separation condition from the sign of a distance difference for all circular placements.
use_when: Labels have both additive and multiplicative unit-circle coordinates.
kind: rigidity
field: Complex analysis and plabic geometry
status: proved
checked: Codex verified the rational function, critical count and both signs under degeneration.
source: https://hexagonmath.org/2612.08213v1 §3, weak separation theorem
found: 2026-12-26
---

## Statement

PROVED. Let $2\le k\le n-2$, $S,T$ be $k$-subsets and $v_j$ distinct points in prescribed cyclic order on the unit circle. Put $x_S=\sum_{j\in S}v_j$, $y_S=\prod_{j\in S}v_j$, $m=|S\setminus T|$. The difference $|x_S-x_T|^2-|y_S-y_T|^2$ is zero for $m\le1$. For $m\ge2$ it is strictly positive if a chord separates the two exclusive sets, strictly negative if they alternate around the circle, and attains both signs over placements in every other order.

## Why it works

CHECKED. Remove common labels. Choose $v_j=e^{2i\theta_j}$, $\omega=e^{i(\sum_S\theta_j-\sum_T\theta_j)}$ and
$$g(z)=\omega\prod_{S}(1-z/v_j)/\prod_T(1-z/v_j).$$
This is real on the circle, $|g'(0)|=|x_S-x_T|$ and $2|\Im g(0)|=|y_S-y_T|$. For alternation each pole interval covers the real line, exhausting all $m$ preimages. Apply Schwarz–Pick into a half-plane. For separation, Rolle on contiguous zeros and on reciprocal zeros accounts for all $2m-2$ critical points. If $g(0)$ is real the nonzero derivative suffices. Otherwise the component over its half-plane containing zero maps properly without branching and hence bijectively. Apply Schwarz to the inverse after uniformizing the half-plane. Equality in either argument would give degree one.

PROVED. In mixed order collapse adjacent unlike pairs until four runs remain, then shorten adjacent long opposite runs to obtain alternation on four points. Alternatively protect two consecutive equal labels and cancel the rest in unlike pairs to get separation. The square gives differences $-4$ and $8$, which persist by continuity.

## Limits

ARGUED. One placement cannot certify weak separation by a positive sign. I did not verify the full tiling or amplituhedron construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. Individual eigenphases do not control the product of noncommuting plaquette holonomies.
