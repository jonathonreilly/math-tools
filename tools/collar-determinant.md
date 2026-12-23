---
name: Exterior-power estimate across common collars
does: Charge many independent modes simultaneously without multiplying endpoint costs at every transition.
use_when: A whole matrix of pairings factors through the same intermediate maps.
kind: counting
field: Spectral theory
status: proved
checked: Scan author checked the homogeneous trace tail
source: Hexagon 2612.05720v1 [Pei, Proposition 2.1, pp. 3–8](https://hexagonmath.org/pdf/2612.05720v1#page=3) [2026-12-22 L345–357](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L345-L357)
found: 2026-12-22
---

## Statement

For Hilbert–Schmidt maps $T_l$ with composable product and norms $\le B_l$, and two endpoint lists $u_i,v_i$ of length $s$, $|\det[\langle u_i,T_m\cdots T_1v_j\rangle]|\le\|\bigwedge u_i\|\|\bigwedge v_i\|\prod_l(B_l/\sqrt s)^s$. For eigenvalues $1=x_1\ge x_2\ge\cdots\ge0$, $x_2\le\rho<1,\sum x_i^2\le B^2$, integer $q>2,J\ge2$, $\sum x_i^q\le1+(J-1)\rho^q+B^2(B/\sqrt{J+1})^{q-2}$.

## Why it works

Take exterior powers and use the arithmetic mean of squared singular values on the top $s$. For the tail peel off two powers and use $x_{J+1}\le B/\sqrt{J+1}$.

## Limits

Common maps matter. Two almost-unit eigenvalues spoil the leading term even if higher determinants vanish. Multiplicity can destroy a uniform Hilbert–Schmidt bound.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Take $D=qd$ and $x_i$ the eigenvalues at $d$ normalized to top one on the same spatial cube. Twice the log of the upper bound controls $h$. Shorter $d$ requires new $B,\rho$.
