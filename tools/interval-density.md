---
name: Diagonal density and stationarity of superadditive interval costs
does: Extract an infinitesimal cost and show that shifting a monotone conditioning depth is negligible at dyadic scales.
use_when: A two-parameter entropy budget is superadditive in width and monotone under extra conditioning.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex by exact partition insertion and summable translation integrals
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-local-smoothing-for-the-three-dimensional-wave-equation-September-24-2026/paper.pdf §9, diagonal differentiation and dyadic stationarity, compare §5 replica budgets
found: 2026-12-22
---

## Statement

**PROVED** Let $0\le J(x,y)\le M(y-x)$ be continuous for $x\le y$ on a compact interval with $J(x,z)\ge J(x,y)+J(y,z)$ for $x\le y\le z$. Then $J(x,x+h)/h\to m(x)$ almost everywhere as $h\downarrow0$, where $0\le m\le M$ and
$$
 \int_x^y m=\inf_{\mathcal P}\sum_{[u,w]\in\mathcal P}J(u,w)
$$
over finite interval partitions. For a jointly measurable family $J(a,x,y)$ with these properties, common $M$ and nonincreasing in $a$, take a jointly measurable version of $m$ nonincreasing in $a$. For each fixed $K>0$, almost everywhere in the interior, along $h=2^{-n}$,
$$
 J(a,x,x+Kh)-J(a+Kh,x,x+Kh)=o(h).
$$

## Why it works

**CHECKED** Joining partitions and inserting a cut gives equality of the infimum with the sum of the two infima. Its primitive is Lipschitz. Subtract this additive part. For the nonnegative superadditive remainder choose a partition of total cost below $\delta$. Within its cells take a Vitali subcover of intervals with remainder above $\epsilon$ times length at arbitrarily small lengths. Disjoint selected lengths sum to at most $\delta/\epsilon$. Then differentiate the additive part. A rational limsup supplies the version. For the second assertion integrate the nonnegative difference in $a$. Only two end strips remain, giving at most $MK^2h^2$. Divide by $h$ and sum.

## Limits

**CHECKED** $J(x,y)=(y-x)^2$ on $[0,1]$ has zero diagonal density and positive total cost. A zero derivative does not eliminate a macroscopic remainder. The second conclusion is dyadic and almost everywhere, with no prescribed exceptional point allowed. I did not check construction of the packet profiles.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth trying on conditional information of nested separator observations. Prove monotonicity after fixing one observation scheme, normalize in physical units, and test whether separated intervals retain a positive superadditive remainder. The square example kills any deduction from zero tangent alone.
