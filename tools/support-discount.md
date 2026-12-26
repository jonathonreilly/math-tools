---
name: Reciprocal mass for exceptional supports
does: Keep one threatened support admissible while shrinking a rank for two opposing families.
use_when: A small exceptional region carries most of one certificate and one can recurse on a list of such regions.
kind: multiscale
field: Randomized game algorithms
status: proved
checked: CHECKED by Codex by varying the discount and locating the exact break-even point
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Randomized-quasipolynomial-time-mean-payoff-games-September-25-2026/paper.pdf §3, reweighting, §§5–6, orientation and pointwise comparisons
found: 2026-12-22
---

## Statement

PROVED · Let a nonempty finite set carry positive rational weights $\alpha_i,\beta_i$ and budgets $k,m>0$. Positive supports $S$ cost $\alpha(S)\le k$, negative ones $\beta(S)\le m$. Write $R=km\sum_i1/(\alpha_i\beta_i)$ and normalize the summands to a probability $\mu$. Given $H$ with $\mu(H)\le1/2$, halve $\alpha$ on $H$ and set $k'=3k/5$. Every positive support with $\alpha(S\cap H)>4k/5$ remains feasible, as do all negative supports. Then $R'\le0.9R$. Swap signs freely. Below $R=1$ no coordinate can occur on both sides.

## Why it works

CHECKED · More generally discount by a factor $t\in(0,1)$ on a set of mass $p$ carrying at least fraction $s$ of the original budget. The sufficient new budget factor is $1-(1-t)s$. The rank ratio is
$$
 [1-(1-t)s][1+(1/t-1)p].
$$
It is below one precisely for $s>p/(t+(1-t)p)$. At $t=p=1/2$, $s=4/5$ leaves the stated margin.

PROVED · The paper averages centers computed with opposite reduced budgets. A light projected support qualifies for both tests and forces a definite deviation drop. Many drops put the threatened core in a displacement set. Otherwise a uniformly sampled past center usually gives a heavy support for recursion. For a lower bound one good rescue call suffices in a coordinatewise maximum. All calls must respect the other side.

## Limits

ARGUED · The exceptional set must be cheap in reciprocal mass. Disjointness from most coordinates by cardinality is insufficient. The random guarantee concerns each fixed comparison separately, using fresh randomness after the comparison is fixed. I did not replay the complete probability budget.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. A delocalized mode with equal costs on all sites saturating its budget has at most half its cost on any half-mass region.
- Polynomial-time mean-payoff games, ARGUED · Test whether a short deterministic list captures all heavy supports without branching anew at each rank.
