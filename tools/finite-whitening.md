---
name: Finite-range inverse square root with signed defect
does: Replaces an exponentially localized change of Gaussian variables by a finite stencil with a small finite-range error.
use_when: Local cutoffs must stay on actual finite supports after a change to independent coordinates.
kind: multiscale
field: Statistical mechanics
status: proved
checked: Codex inspected the range and norm lemmas and derived the improved sign bound by hand. No project build.
source: https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/LargeField/Base/BaseFRWhite.lean#L130-L400, sqrtTrunc_hasRange, whiteDefect_hasRange and norm_whiteDefect_le.
found: 2026-12-22
---

## Statement

**PROVED** On any finite nonempty metric set let $K$ be a complex matrix, $\|K\|_{2\to2}\le q<1$, with entries zero beyond distance $r\ge0$. For integer $R\ge0$ put
\[
 S_R=\sum_{i=0}^R w_i K^i,\qquad w_i=4^{-i}{2i\choose i},
 \qquad D_R=S_R^2(I-K)-I .
\]
The ranges are at most $Rr,(2R+1)r$ respectively and $\|D_R\|\le 4q^{R+1}(1-q)^{-3/2}$.

**CHECKED · refinement by hand.** In fact $\|D_R\|\le q^{R+1}$. On a ball with at most $V$ sites at radius $(2R+1)r$, the absolute row sum is at most $\sqrt V q^{R+1}$. For real symmetric $K$ and precision $\alpha(I-K)$, $\alpha>0$, set $x=\alpha^{-1/2}S_R u$. The new precision is $I+D_R>0$. Retain the Jacobian $\alpha^{-n/2}|\det S_R|$ in dimension $n$.

## Why it works

**PROVED** Multiplication adds ranges. The source compares the square with the full binomial series and sums the tail.

**CHECKED** Let $b_j$ be the coefficient of $z^j$ in $(\sum_{i=0}^R w_i z^i)^2$. Then $b_0=\cdots=b_R=1$ by squaring the infinite series through degree $R$. From $j=R$ onward the index interval $j-R\le i\le R$ shrinks and each surviving $w_{j-i}$ decreases, since $w_{h+1}/w_h=(2h+1)/(2h+2)$. With $b_{2R+1}=0$,
\[
 -D_R=\sum_{j=R+1}^{2R+1}(b_{j-1}-b_j)K^j .
\]
The coefficients are a probability vector. Apply the triangle inequality, then Cauchy–Schwarz to a row. This sign is a coefficient statement, independent of the signs of the eigenvalues.

## Limits

**CHECKED** No bounded stencil gives a uniform small error by this argument as $q\uparrow1$. Changing variables also changes the field domain. A confining potential or a control of boundary factors is needed. A different polynomial can be faster on a long positive spectral interval.

## Tried on

- **ARGUED · Wilson SU(2) (2026-12-22), open.** LANE already uses a Legendre polynomial on the identity fibre in gap-weak-tail-astra62.md §A finite-range Gaussian change of variables. Try the signed defect on a uniformly conditioned constrained slice with holes and compare row budgets at equal range. Kill if $q$ tends to one, the coordinates themselves spread, or a Jacobian differs between periods without a summable estimate. The free final field fails the first test.
- **ARGUED · Low-temperature O(N) expansion (2026-12-22), open beyond the base step.** A candidate where rough cutoffs forbid differentiating the integrand.
