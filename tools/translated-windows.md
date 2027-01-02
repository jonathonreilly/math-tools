---
name: Uniform form bounds from all translated frequency windows
does: Turn coercivity on overlapping cubes into a global lower bound with an explicit boundary error.
use_when: An operator admits uniformly summable off-diagonal approximations but extremizers can escape to infinity.
kind: local-to-global
field: Dispersive equations
status: proved
checked: Codex checked the overlap multiplier, two approximation costs and the boundary countertest.
source: https://hexagonmath.org/2612.09439v2 §7 Averaging spatial frequency projections, §8 induction on rank
found: 2026-12-29
---

## Statement

**PROVED.** Let A be a bounded self-adjoint form on \(\ell^2(\mathbb Z^d)\), possibly restricted to a coordinate subset by zero extension. For R a positive integer let \(P_k\) project onto \(k+\{0,\ldots,R-1\}^d\). Suppose \(\|A-C\|\le\epsilon\) and \(|C_{uv}|\le b(u-v)\) with nonnegative summable b. Then
\[
 \left\|A-R^{-d}\sum_k P_k A P_k\right\|
 \le 2\epsilon+\sum_h b(h)\left[1-\prod_i(1-|h_i|/R)_+\right]=:\eta .
\]
The sum is interpreted as a form. If each compression has upper bound q (or lower bound a) on its range then A has upper bound q+η (or lower bound a−η). If for every ε>0 one b works throughout a family in fixed dimension, the averaging error tends to zero uniformly in that family.

## Why it works

**CHECKED.** Each coordinate belongs to exactly \(R^d\) cubes. This pays ε for the averaged error as well as ε for the original. Count cubes containing both indices to get the product, and apply convolution domination. Dominated convergence handles the tail. For self-adjoint A the same proof works with an operator-norm bound for the discarded matrix replacing the absolute sum.

## Limits

One fixed central cube misses translations. The symmetric average of shifts by ±R on the line has norm one and every length-R compression is zero. Fixed-dimensional bounds need not survive an increasing number of coordinates. The paper's heat-flow recursion was not independently verified.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open, worth testing on the full-phase route. Grade centred gauge-invariant words by one integer, orthogonalizing the filtration, and compress \(A=e^{-tH}|_{\Omega^\perp}\) at a fixed physical t. First test the discarded couplings from low to arbitrarily high grades. If they have order-one norm uniformly far out, this localization fails. Even small error still requires a strict bound in every translated window, including high grades. See [Jacobi windows](jacobi-windows.md) for an exact tridiagonal grading by successive physical time shifts.
