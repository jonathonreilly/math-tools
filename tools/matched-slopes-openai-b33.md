---
name: Matching convex slope changes across a product
does: Lower-bound an incremental cost by moving inputs and outputs together while preserving a supplied profile.
use_when: A product has many possible decompositions of one conserved positive quantity.
kind: comparison
field: Arithmetic tensor geometry
status: proved
checked: Codex checked the hinge comparison, ray direction and geometric tail formula. The arithmetic probe realization is an input.
source: "[Varying input radii](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L8691-L8725) · [Subsequent increment and matched slopes](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L8757-L8854) · [Degree estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/build/main.tex#L9060-L9094)"
found: 2026-12-26
---

## Statement

PROVED finite comparison. Let $a_i\ge1$ be integer multiplicities and $R_i$ positive increasing functions on $[A,B]\subset(0,\infty)$ with $\sum R_i(r)=r$. Write $\rho_i=R_i/a_i$. Choose finitely many knots $v_l\in(A,B)$ and jumps $\delta_l>0$. Define
$$g(u)=\sum_l\delta_l(u-v_l)_+,\qquad
g_i(u)=\sum_l\delta_l(u-\rho_i(v_l))_+.$$
For every split $r=\sum_i\sum_{\nu=1}^{a_i}r_{i\nu}$ into nonnegative radii,
$$g(r)\le\sum_{i,\nu}g_i(r_{i\nu}),$$
with equality at $r_{i\nu}=\rho_i(r)$ for $r\in[A,B]$.

Let $C(f_1,\dots,f_k;F)$ be a finite jointly convex incremental cost on bounded nonnegative profiles. Assume that whenever $rF(r)\le\sum r_{i\nu}f_i(r_{i\nu})$ on all splits, $C(f;W+F)\le K(W)<\infty$ independently of the supplying profiles. Then for all $z\ge0$,
$$C(0;W)\ge C((zg_i(u)/u)_i\,;\,W+zg(u)/u)$$
with ratios extended by zero at zero.

## Why it works

CHECKED. Apply subadditivity of positive part at each knot. The prescribed split makes all differences have the same sign. The displayed cost is convex and bounded above on a half-line, hence nonincreasing. In the paper independence makes the subtracted input cost linear. Monomial availability then depends on the minimum of fresh degrees. For independent geometric variables $G_i$ on nonnegative integers of means $M_i>0$,
$$\mathbb E\min_i\lfloor G_i/a_i\rfloor=(\prod_i(1+1/M_i)^{a_i}-1)^{-1}$$
by summing joint tails. If $M_i/b\to c_i>0$, division by $b$ gives $1/\sum_i a_i/c_i$ in the limit.

## Limits

A difference of two convex costs need not be convex. The supply bound must hold for the **entire** ray. I did not verify the source's full product rule or degree realization.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth testing on a joint positive spectral representation. Give the two slabs matched shifts only after exhibiting an additive conserved quantity and an affine subtracted cost. Test a two-state interface for convexity after subtraction. SU(2) spin is not additive under fusion, and a photon obeys many scalar energy comparisons.
- Arithmetic height inequalities (2026-12-26) · CITED use to replace a minimum mass by a weighted harmonic mean.
