---
name: Pair shadows of uncovered quadruples
does: Bound residual block demand after gluing two partially specified links.
use_when: An enormous search branches on how to complete two overlapping designs.
kind: computation-to-proof
field: Covering designs
status: proved
checked: CHECKED the nested ceilings, symmetry reduction and moment contradiction by hand, upper witness by Lean
source: https://hexagonmath.org/2612.05838v1 §§2–4 pp. 2–4
found: 2026-12-22
---

## Statement

PROVED. Let $\mathcal U$ be the family of uncovered 4-sets on $V$. To complete with $m$ further $k$-sets on $V$, $k\ge4$, one needs
$$\sum_i\left\lceil\frac1{k-1}\sum_{j\ne i}\left\lceil\frac{|\bigcup_{Q\in\mathcal U,\ Q\supset\{i,j\}}(Q\setminus\{i,j\})|}{k-2}\right\rceil\right\rceil\le mk.$$
Apply after fixing the rows through both marked points and gluing two lists of rows through just one each. Given common rows $A$, take one first list per orbit of $\mathrm{Aut}(A)$ and **all** labelled second lists, allowing equality.

## Why it works

One new block through a pair supplies at most $k-2$ distinct companions. Charge required pair occurrences to each endpoint, dividing by $k-1$ before rounding at the endpoint. A single permutation normalizes the first side and carries the second along. Here $k=8,m=6$ and the reported minimum demand is 50 against 48.

CHECKED also the other branch. For eight minima and $t$ minima per block, §4 gets sums of $5-t$ and its square equal to 4 and 16 through each minimum. With global square sum 93, $\sum(2-t)(5-t)^2=58$ forces at least four $t=1$ blocks. Each uses its point's entire square allowance, so four distinct points can occur elsewhere only at $t=5$. Thus $t\le5$ everywhere. Equality of the squared sum and sum of squares now forces only 1 and 5, incompatible with 120 incidences on 29 blocks mod 4.

## Limits

CITED numerical minimum and link tables. I did not replay the search or verify the uniform pair input for the moment argument. CHECKED the 30-block upper construction separately via Lean incidence masks. The demand is only necessary. Taking separate orbits of both lists can lose cases.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct spectral use seen. Try covering-design lower bounds where residual completion is costlier than generating links.
