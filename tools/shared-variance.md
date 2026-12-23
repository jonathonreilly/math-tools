---
name: One predictable variance array across dyadic cuts
does: Budget discrepancies between half-block averages without assuming fourth moments of local costs.
use_when: The same variance increments can be grouped consecutively across many levels.
kind: multiscale
field: Probability
status: proved
checked: Scan author checked the shared rare-exterior obstruction
source: Hexagon 2612.05715v1 [Yan Ru Pei, Proposition 3 and Lemmas 4–5](https://hexagonmath.org/pdf/2612.05715v1#page=6) [2026-12-22 L204–212](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L204-L212)
found: 2026-12-22
---

## Statement

For one square-integrable array $q$ on a finite binary partition tree with equal-mass halves, write $A_B,D_B$ for child averages and $\mu$ for normalized mass. Then $\sum_{B\text{ internal}}\mu(B)(A_B-D_B)^2/4\le E_\mu q^2-(E_\mu q)^2$. If a local increment is dominated by $\min(X,Y)$ for two independent nonnegative costs, its fourth moment is at most $EX^2 EY^2$.

## Why it works

Refining a parent gains exactly the weighted squared discrepancy in the mean square. The source orders dyadic subtiles consecutively, bounding changes both by local disorder and by cutting a surrounding ring. A stopped tilt forces repeated discrepancies when variance stays high.

## Limits

The same array is essential. Conditional independence still requires $E[E(X^2|O)E(Y^2|O)]$. If both conditional second moments equal $1/p$ on the same probability-$p$ event the cost is $1/p$.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Test shared exteriors before using the variance argument. The source's normalized order $1/\log(2+\log R)+R/L$ for iid planar tile energy errors is too slow for summability and does not bound the mean.
