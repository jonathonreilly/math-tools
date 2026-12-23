---
name: Minimum-cost color merger for multislice entropy
does: Compute the sharp swap entropy constant by minimizing over partitions of colors.
use_when: Uniform words have prescribed multiplicities and a rare class may dominate.
kind: bound
field: Combinatorics
status: proved
checked: none
source: Hexagon 2612.04627v1 [Siyuan Li, Theorem 1 and Lemma 2](https://hexagonmath.org/pdf/2612.04627v1#page=1) [2026-12-20 L269–279](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L269-L279)
found: 2026-12-20
---

## Statement

On the uniform law $\mu$ on words with fixed positive counts of at least two colors, write $\psi(s,t)$ for the equal-weight Jensen gap of $x\log x$. For $f\ge0$, $\sum_{i<j}E_\mu\psi(f,f^{ij})\ge c\operatorname{Ent}_\mu f$ with optimal $c=(\log2)\min_{\mathcal P} \sum_{A<B}R_AR_B/\log(n!/\prod_A R_A!)$. Here $f^{ij}$ swaps positions and partitions have at least two classes with occurrence totals $R_A$.

## Why it works

Group original swap costs by color classes. Merge the pair minimizing cost per unlike pair $x$. Future rates are weighted averages so selected rates increase. Conditional expectation commutes with swapping, hence the binary bound charges entropy loss $x\Delta\log(n!/\prod R_A!)/\log2$. Sum by parts. Indicators of fixed coarse words give equality.

## Limits

Minimizing only over singleton classes misses $(4,4,1)$ where merging the fours reduces $24/\log630$ to $8/\log9$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Worked on permutation posteriors in [hidden matching](shuffle-information.md). Exchanging spatial patches in one history also changes boundary weights.
