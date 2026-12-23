---
name: Influence from fractional bounds on all block changes
does: Force a large one-coordinate increment from variance and a pointwise budget, without a polynomial assumption.
use_when: At each configuration a different small set of weighted coordinates can pay for every change.
kind: concentration
field: Boolean Fourier analysis
status: proved
checked: Codex checked threshold integration and the transitive specialization. The full optimization of weights was not reproduced.
source: https://arxiv.org/pdf/2611.09773 Theorem 1.3, Proposition 7.4 and Theorems 7.6, 7.10
found: 2026-12-22
---

## Statement

**PROVED** On the uniform sign cube let $f$ be real with positive variance. Suppose each $x$ admits $a_i(x)\ge0$ with $\sum_i a_i(x)\le K$ and $|f(x)-f(y)|\le\sum_{i:x_i\ne y_i}a_i(x)$ for all $y$. Write $L_j=E|f(x)-f(x^j)|$ for a single flip. Then $\max_j L_j\ge\operatorname{Var}(f)^{3/2}/(6K^2)$. If $f$ is invariant under a transitive permutation group of the $n$ coordinates, $\operatorname{Var}(f)\le 6^{2/3}K^2 n^{-2/3}$.

## Why it works

**PROVED** The [wing permutation](wing-permutation.md) bounds the reciprocal overlap of rows at opposite-level points, first at antipodes, then on all faces. At threshold $t$, the Boolean indicator has rows $a_i(x)/|f(x)-t|$ away from equality. For any positive $w_i$, put $s_{xy}=\sum_{x_i\ne y_i}w_i a_i(x)a_i(y)$. The integrated inequality is
$$\sum_{f(x)>f(y)}\frac{(f(x)-f(y))^3}{6s_{xy}}\le 4^{n-1}\sum_i L_i/w_i.$$
Optimizing the weights on pairs crossing a median controls the third central absolute moment about that median by $6K^2\max_j L_j$.

**CHECKED** Integrate $(f(x)-t)(t-f(y))$ between the two levels to get the cube divided by six. A boundary edge contributes its absolute jump. Each crossing pair has positive overlap since the two rows must both pay for any intermediate Boolean value on the differing coordinates. Finally $\sum L_j\le K$ by singleton flips. Symmetry makes all increments equal.

## Limits

A budget for infinitesimal changes or typical configurations is insufficient. The uniform cube law is essential. For bounded degree-d polynomials with absolute value at most one the paper uses the known row budget π²d². The conclusion therefore deteriorates when d grows.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. On a conditional cube of independent fair centre signs test whether the boundary response has a uniform block-change budget. Check unbiasedness and transitivity after conditioning first. Ordinary Wilson signs at large β are biased. Small variance on a conditional cube leaves variance of the conditional mean uncontrolled.
- Aaronson–Ambainis influence conjecture (2026-12-22) — PROVED in the source through an additional averaging step for squared increments.
