---
name: Adaptive threshold graphs with deletion caps
does: Cover an energy sublevel by order-statistic boxes and reject many graphs at once using smaller-system bounds.
use_when: A single distance threshold leaves many nearly indistinguishable dense graph cases.
kind: computation-to-proof
field: Global optimization
status: proved
checked: CHECKED by Codex by verifying the maximal-rank argument including ties and the direction of the deletion bound.
source: https://doi.org/10.5281/zenodo.25652240 §17.3, pp. 45–47 and §18.2
found: 2026-12-26
---

## Statement

**PROVED** as the coverage argument in the LJ9 replay. Sort $m$ edge values $q_{(1)}\ge\cdots\ge q_{(m)}$. Fix $0\le K<m$, nondecreasing $T_0,\dots,T_{K+1}$, and suppose $q_{(K+1)}<T_{K+1}$. Some $k\in[0,K]$ and a set $H$ of $k$ edges admit a common separator $\theta\in[T_k,T_{k+1}]$ with $q_e\ge\theta$ on $H$, $q_e\le\theta$ off it.

Suppose $E=\sum_e V(q_e)\le U$, $V\ge-1$, and $V$ nondecreasing above $T_0$. If deleting a vertex set removes edges $I$ and the remaining energy is at least $L$, then, when $V(T_k)>-1$,
\[
|I\cap H|\le \left\lfloor\frac{U-L+|I|}{1+V(T_k)}\right\rfloor.
\]

## Why it works

**CHECKED.** Take the largest $k\ge1$ satisfying $q_{(k)}\ge T_k$, or zero if none. Select the first $k$ with ties broken arbitrarily. The choice $\max(T_k,q_{(k+1)})$ works including $k=0$. Sum $V+1$ over removed edges. Every selected one costs at least $V(T_k)+1$ and none contributes negatively.

## Limits

For variable $k$ use its own threshold in every deletion cap. The enumeration and numerical exclusions for LJ9 are reported as rational whole-box replay with conditional Lean assembly. I checked only the cover and pruning implication.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. A positive face-loss budget could stratify exceptionally rough plaquettes. Reject if the budget grows like lattice volume or no uniform lower bound survives deletion.
