---
name: Quadratic extraction by sharing site energy
does: Extract a global Gaussian factor with local nonnegative remainders even on large fields.
use_when: Edge coordinates cost energy only together with neighboring site defects.
kind: bound
field: Lattice gauge theory
status: proved
checked: none
source: [arXiv 2612.00849](https://arxiv.org/abs/2612.00849) §IV.1 Lemmas 1–2, [2026-12-02 L26–31](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-02-luna.md#L26-L31)
found: 2026-12-02
---

## Statement

On a graph of degree at most four take nonnegative site and edge costs $S_x,S_e$, $N\ge1,c>0$. Assume $|q_x|^2\le cN^3 S_x$ and $|q_{xy}|^2\le cN^4(S_{xy}+S_x+S_y)$. Then $\sum_i S_i=\lambda\sum_i |q_i|^2/2+\sum_i W_i$ over sites and edges, with $\lambda=1/(4cN^4)$ and each $W_i\ge0$.

## Why it works

Before subtracting the quadratic, allocate $S_x/8$ to every incident edge. Each site keeps at least half and each edge sees at least one eighth of its controlling sum.

## Limits

The edge bound costs four powers of $N$. The source gives an obstruction to replacing four by two in its coordinates. Expansion convergence needs additional estimates.

## Tried on

- Yang–Mills mass gap (2026-12-02): Open. Check the global action inequalities away from the vacuum and their size dependence. The twisted two-torus expansion and two-particle analysis in §§V–IX keep $N$ fixed.
