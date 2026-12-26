---
name: Complementary factorial lifts of integer occupancies
does: Remove binomial multiplicities exactly while using different extensions for addition and omission tests.
use_when: A binary expansion overcounts profiles and a single extension lacks one quadratic signature.
kind: algebraic
field: Counting constrained tables and polymatroid bases
status: proved
checked: CHECKED by Codex by splitting constant and zero-sum copy modes and recomputing the obstruction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Cell-Bounded-Contingency-Tables-September-24-2026/main.pdf §4, signatures of the two lifts and the counterexample | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Common-Integer-Polymatroid-Bases-with-Binary-Capacities-October-5-2026/polymatroid-fpras.pdf §7, counting via paired labels
found: 2026-12-22
---

## Statement

PROVED · Let $b_s$ be positive integers less than $W$, $p=\sum_s b_s$. Use $b_s$ labeled pairs of row and column copies for each cell. On the full integer slice $0\le x_s,y_s\le b_s,\ \sum_s(x_s+y_s)=p$ take $h>0$ with both addition and removal tests of [balanced summation](balanced-signature.md). On all $p$-subsets, using the selected row and column counts, define
$$
 f=h\prod_s\frac{x_s!y_s!}{b_s!},\qquad
 \tilde f=h\prod_s\frac{(b_s-x_s)!(b_s-y_s)!}{b_s!}.
$$
On transversals (one choice per pair) these agree, and their sum over each balanced profile is $h$. On one-empty-one-full defects, $W^{-2}\le\tilde f/f\le W^2$. The matrix of weights of $f$ after omitting two distinct copies from any $p+2$ display has at most one positive eigenvalue, with diagonal zero. The corresponding assertion for adding two to a fixed $p-2$ set holds for $\tilde f$.

## Why it works

CHECKED · A balanced profile has $\prod_s\binom{b_s}{x_s}$ realizations. A deficit cell contributes $(x_s+1)(y_s+1)$ to the ratio and a surplus cell contributes $1/(x_sy_s)$. In a removal display of counts $n_u$, split vectors into constants within each copy group and zero-sum parts. The latter give nonpositive squares with zero cross terms. On constants the ordered multiplicities $n_un_v$ or $n_u(n_u-1)$ cancel the factorial reductions, leaving a common positive scalar times the integer test. For additions use the remaining capacities. Balanced summation at capacity one handles later pair eliminations.

## Limits

CHECKED · With constant $h$, capacities $3,2$ and the first three row copies already selected, the addition test for $f$ on group constants $a$ for the three first-cell columns and $b$ for the four other copies gives $6a^2+12ab+8b^2=6(a+b)^2+2b^2$. Two positive directions remain. Comparability is asserted only on the target and single defects. I did not verify the oracle running times.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · A possible bookkeeping device for truncated representation labels. Fail immediately if the number of realizations depends on intertwiners after the occupancy profile is fixed. A growing label cap would also enter the defect comparison.
- Counting integer flows, PROVED · The cell-bounded paper §8 applies its table construction to bounded flows.
