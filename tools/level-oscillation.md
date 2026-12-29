---
name: Comparing two functions by sweeping connected levels
does: Force a positive mixed oscillation cost from continua on which one function is constant and the other varies.
use_when: A family of separating levels exists with no measurable way to choose the separators.
kind: bound
field: Geometric analysis
status: proved
checked: CHECKED by Codex via a finite rectangle cover in the joint range, including a thickened version. Existence of separating levels on the boundary was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/paper.pdf §3, finite-cell comparison and §6, pair alternative (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Modulus-Proof-of-Cannons-Conjecture-September-23-2026/build/sections/02_scalar.tex#L437-L468)
found: 2026-12-28
---

## Statement

PROVED. For continuous real $f,w$ on a compact set $K$ covered by finitely many nonempty compact cells $B_i\subseteq K$, suppose every $t$ in an interval $J$ has a nonempty compact connected $D_t\subset K$ with $f=t$ there and $\operatorname{osc}_{D_t}w\ge b>0$. Then
$$b|J|\le\sum_i\operatorname{osc}_{B_i}f\operatorname{osc}_{B_i}w
\le\left(\sum_i\operatorname{osc}_{B_i}^2 f\sum_i\operatorname{osc}_{B_i}^2 w\right)^{1/2},$$
where oscillation is maximum minus minimum. The cells may instead extend outside $K$ within the domain of the functions.

CHECKED variant. If $|f-t|\le\epsilon$ along each $D_t$, replace the first factor in each summand by $\operatorname{osc}_{B_i} f+2\epsilon$, and use that change also in the first square sum.

## Why it works

CHECKED. Cover the joint image by the rectangles given by the two separate range intervals, expanding the horizontal sides by $\epsilon$. At each $t$ the vertical section contains the interval $w(D_t)$ of length at least $b$. Integrate the vertical lengths of the finite union and upper bound by the sum of rectangle areas. There is no need to integrate the assignment $t\mapsto D_t$. In particular if the level width and $b$ persist, both squared oscillation sums cannot go to zero.

PROVED use. Compare two magnifications outside their two puncture neighborhoods. If neither has enough variation near the other puncture, choose a path with a gap in the first coordinate and separated range in the second. Excluding the first coordinate’s range at the other puncture leaves an interval for the sweep. Fix this pair and its positive margins **before** passing to fine approximants.

## Limits

Two disconnected points at the same level need not fill an interval. The approximate version can lose $2\epsilon\sqrt{\#\text{cells}}$ in the first norm. A shrinking gap must be compared quantitatively with the energies.

## Tried on

- Yang–Mills (2026-12-28) · CHECKED · the smooth-profile test fails to give a small cost. In a rectangle of log box size versus coupling use a continuous interpolation of the doubling defect and take the second coordinate to be log size. If every level between two thresholds separates the coupling ends by a connected crossing, charge those crossings to mixed finite differences. A smooth traveling profile has mixed cost of order one, and using all intermediate sizes needs control of interpolation errors. See coverage.md.
