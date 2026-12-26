---
name: Absolute error over linear shift families
does: Bound the mean absolute discrepancy of anchored pattern counts by a single uniformity norm.
use_when: Parameters can select either sign of a correlation error after the count is known.
kind: comparison
field: Analytic number theory
status: proved
checked: All differencing directions and the normalization by hand (Codex)
source: https://hexagonmath.org/2612.08073v1 §4.1, Lemma 10, pp. 9–11
found: 2026-12-26
---

## Statement

PROVED in the prime comparison. CHECKED finite form. On $\mathbb F_p$ let $k\ge2$, $z_i\in\mathbb F_p^d$ distinct, $L_i=n+z_i\cdot y$, and fix $j$. Uniform averages satisfy
\[
 \mathbb E_y\left|\mathbb E_n E(L_j)\prod_{i\ne j}G_i(L_i)\right|
 \le \|E\|_{U^k}\prod_{i\ne j}\|G_i\|_\infty .
\]
Here the $2^k$-th power of the norm is the mean of the product on the additive $k$-cube with conjugation at odd vertices. Restricting $E$ by a mask costs at most the sum of absolute normalized Fourier coefficients of the mask as a multiplier on the right.

## Why it works

Choose the conjugate phase of the inner average as a weight in $y$. Remove it by a Cauchy–Schwarz difference along $(1,0)$. For each remaining $i$, solve $(z_j-z_i)\cdot b=1$ using the dot product. Difference in direction $(-z_i\cdot b,b)$ with earlier shifts held fixed. This freezes all copies of factor $i$ at once and gives a unit step on the target. The $k$ steps leave exactly a uniform cube. Linear phases disappear after two differences. To compare two pattern counts telescope over the replaced factor.

## Limits

CITED. The prime application needs a uniformity estimate of Leng with an exceptional-zero correction. PROVED. The lattice-basis cover then pays for exceptional parameter pairs. I did not verify the analytic estimate or all local factors. Equal labels destroy the direction argument and many labels can exhaust the error budget.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Replacing additive shifts by noncommuting parallel transports loses the common freezing directions. Test two paths sharing a link first. Untested.
- Prime tuple conjectures (2026-12-26) — ARGUED. Permits average control with a posteriori bad shifts. A single prescribed tuple can lie entirely in the exceptional set.
