---
name: A minor bound for exceptional torus lines
does: Bounds the height of a primitive line missing the maximum on its plane by a maximal minor divided by twice the deficit.
use_when: A rational plane is known and one needs a finite search with sharp dependence on the deficit.
kind: bound
field: Geometry of numbers
status: proved
checked: CHECKED by Codex by hand, including the equality example. Larger searches were not replayed.
source: https://doi.org/10.5281/zenodo.25643980 §4 Lemmas 8 and 10 p. 6 and Lemmas 33–34 p. 21
found: 2026-12-28
---

## Statement

**PROVED.** Let $B$ have two columns giving an integral basis of $W\cap\mathbb Z^n$ for a rational plane $W$. Set $D=\max_{i,j}|\det(w_i,w_j)|$ for its rows $w_i$. For $v\in W\cap\mathbb Z^n$ primitive, define $M(v)=\max_t\min_i d(tv_i,\mathbb Z)$ and $\Lambda=\max_{y\in W}\min_i d(y_i,\mathbb Z)$. If $M(v)<\Lambda$, then
$$\|v\|_\infty\le D/[2(\Lambda-M(v))].$$

## Why it works

**PROVED.** Write $v=Bu$, $u=(p,q)$ and $m=(-q,p)$. The lift of its orbit in the parameter plane is precisely $m\cdot y\in\mathbb Z$ since $u$ is primitive. The objective is 1-Lipschitz in $\rho(z)=\max_i|w_i z|$. The furthest distance to these levels is $1/(2\rho^*(m))$ by rounding the level and moving along a dual maximizer. By polarity $\rho^*(m)=\min\{\sum|b_i|:\sum b_iw_i=m\}$. Now $v_i=\det(w_i,m)$, which gives the bound by expansion.

**CHECKED.** In $(3,3,-2)^\perp$ the maximal minor is 3 by primitivity of the normal. The point $(1/2,1/2,3/2)$ gives $\Lambda=1/2$. For $(2,4,9)$ the first two speeds cap the minimum at $1/3$ since doubling any residue between $1/3$ and $2/3$ brings it within $1/3$ of an integer. Time $1/6$ attains this. The bound gives exactly 9.

## Limits

**CHECKED.** Scaling $v$ leaves its orbit unchanged and invalidates the height bound without primitivity. There is no cutoff with zero deficit. In rank three one may project a convex superlevel piece along the missed line. **CITED** planar flatness then gives an annihilating integer direction of width at most $1+2/\sqrt3$ on that piece. This is a reduction to candidate planes, requiring a separate treatment of ties.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use. Primitivity of one torus line gives no estimate on the measure of winding sectors.
- Lonely runner conjecture (2026-12-28). **ARGUED, open.** After projection to planes, enumerate primitive exceptions to a target strictly below the plane maximum. First discard planes where the maximum itself is at the target.
