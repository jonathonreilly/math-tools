---
name: Hall slack for surviving capped monomials
does: Force a nonzero coefficient under column capacities despite signs.
use_when: The polynomial factors into powers of linear forms and support has one extra match per row.
kind: algebraic
field: Algebraic combinatorics
status: proved
checked: Dec 18 scan checked center cancellation
source: 2612.29378v1 [Hehui Wu and Ningyuan Yang, Theorems 1.2 and 2.4](https://arxiv.org/html/2612.29378v1) [2026-12-18 L303–308](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L303-L308)
found: 2026-12-18
---

## Statement

Over characteristic zero take $P=\prod_i L_i^{p_i}$ for homogeneous linear forms, positive integral $p_i$ and nonnegative integral caps $c_j$. If every nonempty row set $S$ has $\sum_{j\in N(S)}c_j\ge\sum_{i\in S}(p_i+1)$ over variables occurring there, then some $[x^a]P\ne0$ with $0\le a\le c$.

## Why it works

Match an extra copy of every row. Reduce capacities to the matched totals. The differential-form multiplier gives a unit top coefficient because Euler derivatives have zero Laurent constant term.

## Limits

Rescaling one form can make all surviving coefficients tiny. Nonvanishing need not survive projection.

## Tried on

- Yang–Mills mass gap (2026-12-18): Failed as a Haar witness alone. A fundamental matrix entry is a nonzero polynomial killed by the center.
