---
name: Dimension retained by a decreasing Gram chain
does: Find many nearly isometric directions on most intervals from a terminal determinant budget.
use_when: A family of predictions remains linearly independent while projections shrink it.
kind: counting
field: Operator theory
status: proved
checked: none
source: [shell profiles](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/shell-profiles.tex) § on loss of dimension, manuscript lines 1474–1566, scan [2026-12-19 L467](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L467)
found: 2026-12-19
---

## Statement

Suppose $G_j=P_j^*P_j$ on $\mathbb C^d$ satisfy $MI\ge G_0\ge\cdots\ge G_n\ge mI>0$. For any $\kappa>0$, all but at most $\log(M/m)/\kappa$ steps have a subspace of dimension at least $\lceil d/2\rceil$ on which $\|P_{j+1}v\|\ge e^{-\kappa}\|P_jv\|$. If observed $Q_j$ and transfer $T$ satisfy $\|Q_j-P_j\|,\|TQ_j-P_{j+1}\|\le\epsilon\sqrt m$, the same subspace gives ratio at least $(e^{-\kappa}-\epsilon)/(1+\epsilon)$ for $T$ on its $Q_j$ image when $\epsilon<e^{-\kappa}$.

## Why it works

Log determinant decreases telescope to at most $d\log(M/m)$. At a step costing $\le\kappa d$, at least half the eigenvalues of $G_j^{-1/2}G_{j+1}G_j^{-1/2}$ exceed or equal $e^{-2\kappa}$. Pull the subspace back and use the triangle inequality.

## Limits

Control approximation relative to the least singular value. A slowly transmitted direction need not represent a physical state.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. The conditional shell argument uses a common energy-density profile and spatial translates. With square-root collar decay its gapless alternative requires order $T$ nearly preserved directions on most intervals of width order $T^{2/3}$. The trajectory and physical comparison remain inputs.
