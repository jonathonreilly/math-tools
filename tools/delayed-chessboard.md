---
name: Removing multiscale restrictions with a delayed chessboard test
does: Bounds the probability of any failed level using unconditioned reflections and a moment estimate only on a shorter history.
use_when: Conditioning on every earlier good event destroys reflection positivity.
kind: multiscale
field: Lattice gauge theory
status: proved
checked: CHECKED by the reader for the mixed-event exponent, induction and a limitation of the four-dimensional analogue.
source: https://github.com/YuTong94/LatticeDiscretizationLGT/blob/4b5f90bbf94df75a6b63cdf6c2f266980d7199f1/paper/KS_spatial_refinement.pdf §§6.1–6.2 pp. 49–52, Proposition 6.1 and (R1)–(R4)
found: 2026-12-26
---

## Statement

PROVED (scalar form). At each level $j=0,\ldots,J$ there are at most $B$ tilings of $R_j\ge b$ tiles each. Any failure is covered by a bad tile. Let $A_j$ denote simultaneous badness on a maximizing tiling, $u_j=\Pr(A_j)^{1/R_j}$ maximized over tilings, with each single-tile probability at most $u_j$. Write $M_j=\sum_{i\le j}BR_i u_i$, zero for negative indices. Fix $K\ge1$. Suppose
\[
u_j^{R_j}\le e^{-4x_jR_j}+u_j^{R_j-b}M_{j-K},\quad
x_j\ge1,\quad 4BR_j\le e^{x_j},\quad
x_{j-1}\ge x_j+1,\quad x_{j-K}\ge2b x_j
\]
when indices exist. Then $u_j\le e^{-2x_j}$ and the probability of any failure through $j$ is at most $M_j\le e^{-x_j}/2$.

## Why it works

PROVED. In the paper $B=b=8$, $K=200$, $x_j=q_* n_j^{1/50}$, $n_{j-1}\ge2n_j$. Every bad tile forces a distinct expensive plaquette. The energy estimate on the history through $j-K$ and deterministic growth over the intervening steps give the first term. To combine $A_j$ with one older bad tile, shift a grouping into double cubes so that tile fits in one group. Drop just the eight tests there. Chessboard reflection copies the ordinary label to give $u_j^{R_j-8}$. Copying the exceptional label gives $R_j/8$ distinct tests in one earlier tiling, costing $u_i$ after the root. Only now sum over earlier failures. This requires even grouped counts, reflection covariance of the raw map and tiling offsets preserved by the reflections.

CHECKED. If $u_j>e^{-2x_j}$, divide by $u_j^{R_j}$. The old term is at most $1/2$ by the delay, the first at most $e^{-2x_j R_j}$. The new summand and preceding total are each at most $e^{-x_j}/4$.

## Limits

The source concerns fixed physical data in two spatial dimensions. I did not check the entire restricted Taylor expansion, its moment estimates or the reported Lean development. Logarithmic gains at a fixed scale ratio cannot absorb this repeated power loss by the same induction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed for a direct four-dimensional logarithmic budget. Doubling in four axes drops $b=16$ tests. At fixed grouping and delay, $x(n)=c\log n$ gives $x(s^K n)/x(n)\to1$ instead of the required 32. See [the recurrence test](../work/2026-12-23/b00/transfer.md) for a stronger obstruction and a possible repair. This is about the scalar recurrence alone.
