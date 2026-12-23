---
name: Coarse pairing veto by square-root minors
does: Use one finite contingency table to rule out a small full pairing deficit.
use_when: A full likelihood is unavailable but balanced labels on the two sides can be read.
kind: bound
field: Information theory
status: proved
checked: Scan author checked equality for the periodic binary chain
source: [2026-12-21 L443–457](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L443-L457)
found: 2026-12-21
---

## Statement

For two iid pairs with affinity $e^{-h}$ between their true law and the law after exchanging partners, record separate finite labels with joint probabilities $P_{ia}$ in one pair. Then $2\sum_{i<j,a<b}(\sqrt{P_{ia}P_{jb}}-\sqrt{P_{ib}P_{ja}})^2\le1-e^{-h}$. For balanced signs with correlation $\rho$ the left side is $\rho^2/2$.

## Why it works

Recording labels increases affinity by cellwise Cauchy–Schwarz. With $G_{ia}=\sqrt{P_{ia}}$ the recorded affinity is $\operatorname{Tr}((GG^\top)^2)$. Since $\operatorname{Tr}GG^\top=1$, Cauchy–Binet gives the minors.

## Limits

Small minors can hide dependence within cells. Unbalanced binary observations need the general table.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. $|\rho|>\sqrt{2(1-e^{-0.01})}$ excludes the tested box only. The two-state periodic chain saturates the bound at $\rho=2e^{-m/2}/(1+e^{-m})$. Try a loop sign split at its median.
