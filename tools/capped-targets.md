---
name: Averaging residual targets in degenerate graphs
does: Build a capped fractional packing of the full integral domination cost by induction over all target sets.
use_when: Deletion loses one unit and the deleted vertex has few neighbors to compensate.
kind: construction
field: Graph theory
status: proved
checked: Codex checked both induction branches and the sharpness obstruction.
source: https://hexagonmath.org/2612.07587v1 §5.1, capped packing theorem
found: 2026-12-28
---

## Statement

PROVED — Let $H$ be a finite simple graph in which every nonempty induced subgraph has a vertex of degree at most $d$, an integer at least one. For $T\subseteq V(H)$ write $\gamma_H(T)$ for the minimum number of vertices anywhere in $H$ whose closed neighborhoods cover $T$. There is a rational $y$ supported on $T$, $0\le y\le1$, with $y(N_H[v])\le d$ for all $v$ and $\sum y=\gamma_H(T)$. Thus $\gamma_H(T)\le d\,\gamma_f(H;T)$ for the fractional cover relaxation.

## Why it works

CHECKED — Delete a vertex $v$ with $q\le d$ neighbors. In $K=H-v$ use targets $T_0=T\setminus\{v\}$. If the optimum did not decrease, extend a packing by zero and scale down if needed. Otherwise $v\in T$ and the optimum dropped exactly one. Set $y_v=1$. For $q=0$ simply extend. For each neighbor $u$ use the inductive packing for $T_0\setminus N_K[u]$ of the same reduced cost, since adding $u$ would complete a cover. Average these $q$ vectors. Each neighbor has its own zero summand on its entire closed neighborhood, so receives at most $1+(q-1)d/q\le d$. At $v$ each summand misses at least one neighbor and the load is at most $q$. Dividing by $d$ gives a feasible dual fractional packing.

## Limits

For $d\ge2$ take $m>d$ independent vertices, a common neighbor and $m+1$ private copies adjacent to each $d$-subset. Peeling copies proves degeneracy at most $d$. A cover smaller than $m+1$ must hit every subset, requiring at least $m-d+1$ original vertices and one extra. Fractional weights $1/d$ on the original vertices and $(d-1)/d$ at the common neighbor suffice. Thus the factor tends to $d$. The stronger quarter-neighbor constraint for double domination does not follow.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. A bounded number of incident plaquettes gives a degree bound but no unit deletion law for the log partition function.
