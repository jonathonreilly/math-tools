---
name: Common-choice bound for two rankings
does: Bound coincidence of two optimized local choices by the density of shared options under a uniform covering split.
use_when: Each optimum at a vertex can be reduced to a fixed ranking once the exterior is frozen.
kind: bound
field: Probabilistic combinatorics
status: proved
checked: Reader checked the undominated frontier and a direct conditional counting proof
source: https://arxiv.org/pdf/2612.40856 §6.2–6.3 Lemmas 6.4–6.5, pp. 14–16
found: 2026-12-26
---

## Statement

PROVED. Color $d>0$ options uniformly with fixed counts $a,b,s$ summing to $d$, representing first only, second only and both. For two fixed strict rankings each observer takes the highest available option, possibly declining it for an outside option. The probability of choosing the same actual option is at most $s/d$.

Applied to maximum-weight matchings $M_A,M_B$ in the [vacancy coupling](vacancy-cover.md) on $m$ labels of a loopless multigraph, with deterministic global tie order and nonnegative weights, 
$$\mathbb E w(M_A\cap M_B)\le(2p_m-1)W,$$
where $W=\max\sum_e w_e x_e$ over nonnegative $x$ with incident sum at most one at each vertex.

## Why it works

CHECKED. A common winner cannot be dominated in both orders because every option is visible somewhere. List the $k$ undominated options in first preference order. They occur in reverse order for the second observer. A common choice at $i$ requires the pattern of $i-1$ second-only items, a shared one and $k-i$ first-only items. For $s>0$ the sum of probabilities is
$$\frac{s}{d}\sum_{j=0}^{k-1}\frac{(b)_j(a)_{k-1-j}}{(d-1)_{k-1}}\le\frac{s}{d},$$
using falling factorials. Insert binomial coefficients to make the numerator sum $(a+b)_{k-1}$, bounded by the denominator. For $s=0$ coincidence is impossible.

For matchings freeze the vacancy counts and all edges away from a vertex. Each incident edge determines the best completion after deleting its endpoints. This fixes both local rankings. Average $s/d$ back to $2p_m-1$. Dividing common-edge probabilities by that number gives a feasible fractional matching.

## Limits

CHECKED counterexample without coverage. With identical orders and one common option plus one absent from both, agreement is certain despite a shared fraction of one half. Do not let the rankings adapt to the remaining colors. I did not audit the full online competitive ratio.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No fixed-ranking competition with uniform conditional colors is apparent in a Wilson conditional law. No direct use.
