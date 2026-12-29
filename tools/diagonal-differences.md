---
name: Dyadic interpolation of diagonal differences
does: Deduce an order-q lattice difference along a diagonal using only separate differences of order q+1.
use_when: Moving one insertion changes two gaps and separate analytic continuation is available.
kind: multiscale
field: Lattice correlation estimates
status: proved
checked: Dyadic summation and scale cost by Codex
source: https://hexagonmath.org/2612.07483v1 §5, One gap through Filters
found: 2026-12-26
---

## Statement

PROVED in the separate-projections proof, stated for its grid step. Fix $q\ge1$, $R\ge1$ and an integer $N\ge q$ comparable with $R$. Let $H$ on $\{0,\ldots,N\}^2$ be bounded by $B$ and assume $|\Delta_i^{q+1}H|\le A R^{-q-1}$ on each admissible unit stencil in either coordinate. Put $g(j)=H(j,j)$. Then
$$|\Delta^q g(0)|\le C_q(BN^{-q}+AN R^{-q-1}).$$
No mixed derivative premise.

## Why it works

Interpolate on $\{0,l,\ldots,ql\}^2$ in each variable with degree $q$, doubling $l$ from 1. The integer divided differences are convex averages of consecutive ones (insert a missing integer and split the extreme nodes). So on the grid square the error is $\le C_q A(l/R)^{q+1}$ by one-dimensional interpolation twice. On the smaller nodes the difference of successive interpolants has coefficients of this size in coordinates divided by $l$, by fixed Vandermonde inversion. The diagonal difference kills total degrees below $q$. CHECKED. The cost of one level is $\le C_q A l/R^{q+1}$, which sums to $O_q(AN/R^{q+1})$. The coarsest coefficients are $O_q(B)$ and the finest polynomial is exact on the stencil.

In the paper each gap continuation comes from a positive contraction $T$, using $T^z$ for $\Re z>0$. Cauchy at distance comparable with $R$ supplies the separate estimates. A difference of averaging kernels with $q$ vanishing moments is a $q$-fold difference of a compactly supported sequence, moving the gain onto the observable.

## Limits

Constants depend on order. The same sum with only order $q$ accuracy may lose a logarithm. A shrinking separation reduces the usable $N$. The paper's continuation to coincident projections needs additional mirrors and loses a power. I did not check that continuation in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth testing for moving a local insertion between two fixed positive-time collars. Test whether reflected norms after normalization stay bounded at the two shortest admissible gaps. A power of the inverse mesh there survives this lemma. This is a field regularity test and is insensitive to the gauge group.
