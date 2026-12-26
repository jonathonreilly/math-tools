---
name: Two tube constraints with a shared scalar frequency
does: Reduce a product of two longitudinal candidate counts to their minimum without dividing by a crossing angle.
use_when: A squared oscillatory expression has independent angular variables but just one radial variable.
kind: counting
field: Harmonic analysis
status: proved
checked: Codex checked both graph degrees, grid loss and sharpness for parallel directions.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/paper.pdf) §8, both degrees of the retained graph and final Schur estimate [TeX lines 251–375](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/build/sections/07_graph.tex#L251-L375)
found: 2026-12-22
---

## Statement

PROVED (finite geometric core). Let $X_j\subset\mathbb R^d$ be finite, each $\delta$-separated, $\delta>0$, with a fixed unit direction $w_j$ for $j=1,2$. Suppose every tube of radius $\tau\ge0$ parallel to $w_j$ contains at most $M_j$ points of $X_j$. Join $(x_1,x_2)$ to $(y_1,y_2)$ in two copies of $X_1\times X_2$ only if, for $d_j=x_j-y_j$,
$$
 \|\operatorname{proj}_{w_j^\perp}d_j\|\le\tau,\qquad
 |w_1\cdot d_1+w_2\cdot d_2|\le\tau .
$$
Both degrees, hence the $\ell^2$ norm of any edge matrix with entries of modulus $\le1$, are bounded by $\min(M_1,M_2)(1+2\sqrt2\,\tau/\delta)^d$. CHECKED explicit packing constant.

## Why it works

CHECKED. Fix one row and choose the cheaper unknown first. Its scalar contribution is fixed. The other lies within perpendicular radius $\tau$ and a longitudinal interval of length $2\tau$ in **its own direction**. Pack disjoint $\delta/2$-balls inside a ball of radius $\sqrt2\,\tau+\delta/2$. Reversing signs gives the column bound. Cauchy–Schwarz on edges proves the norm bound. A common nonnegative partition of unity can then be summed without counting cap pairs.

PROVED implementation. Select eligible cells by positive integrated symbol square. In each ancestor class one eligible witness controls a whole candidate tube if its enlarged test width covers twice the perpendicular tolerance plus the ancestor diameter times angular uncertainty. Discard nonstationary cell pairs by oscillation before taking absolute values.

## Limits

Without the scalar test both longitudinal counts can multiply. With identical directions, zero tolerance and equal grids of $M$ points on a line, one fixed sum can have $M$ representations. Thus even perfect alignment need not improve the minimum. I did not check every nonstationary derivative budget.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. An exact shared charge can restrict a pair of return labels. Test SU(2) tensor products first. At a fixed output spin, many input spins can couple and weights include multiplicities. A single abelian conservation law alone cannot give the desired distinction.
- Local smoothing with degenerate angular separation — ARGUED, untested. Check the common radial constraint before trying a transversality bound.
