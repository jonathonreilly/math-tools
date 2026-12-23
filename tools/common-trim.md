---
name: Simultaneous trimming before sparse projections
does: Dominate every sparse projection with one retained submeasure and no union over orders.
use_when: Different sparse graphs use different small predecessor sets of the same variables.
kind: bound
field: Probability
status: proved
checked: Scan author checked rare-energy and parity obstructions
source: 2612.35427 [Bob Hough, Proposition 25, p. 15](https://arxiv.org/pdf/2612.35427#page=15) 2612.35427 [credits the strategy to a ChatGPT draft](https://arxiv.org/pdf/2612.35427#page=4) [2026-12-22 L358–367](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L358-L367)
found: 2026-12-22
---

## Statement

Suppose $N$ independent histories each reveal a record and then a completion. Each row's own reported data, determined by its record, have density at most $1+\delta$ against an own-data reference. In any order with at most $d$ earlier neighbors $D_i$ per row, suppose the conditional density of its reported edges, given earlier histories and its record, is $1+\sum_{\emptyset\ne S\subseteq D_i}\beta_{i,S}$ against the edge reference. Each component uses only this record and histories in $S$. Restrict the original measure to successful records where every row satisfies $\sum_{1\le |S|\le d}\|\beta_{i,S}\|_\infty\le\epsilon$ over all candidate subsets, supremum in reported edge values. On every such graph the projected submeasure has density at most $[(1+\delta)(1+\epsilon)]^N$ against product reference.

## Why it works

Impose the row test before choosing the graph. If the conditional density ratio is one plus centered subset components, require the sum of their sup norms over all admissible small predecessor subsets to be at most $\epsilon_i$. Any sparse order uses a subcollection. Dominate the common restriction by the product of local tests. Integrate the last completion at fixed earlier histories and record, then drop that test before pricing its own record. Continue backwards. With $\delta=N^{-4},\epsilon=N^{-3}$ this costs $1+O(N^{-2})$.

## Limits

Integrated mass bounds alone do not imply density bounds. A global parity constraint evades every proper marginal. Dense supports need a separate estimate.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. On discarded event $E$, two readings equal to the same fair sign times $1_E$ lose all their relative covariance however small $\Pr(E)$ is. Price the discarded squared norms relative to the level variance.
