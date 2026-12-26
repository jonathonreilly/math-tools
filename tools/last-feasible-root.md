---
name: Boundary switching at fixed output
does: Select the optimal branch of a two-device system even when the upper load curve folds.
use_when: A shared control trades a monotone saving against two attainable input bounds.
kind: comparison
field: Finite-time thermodynamics
status: proved
checked: CHECKED by Codex by eliminating both inputs and testing loss of monotonicity.
source: https://arxiv.org/pdf/2612.40981v1 — §III, (14)–(17) and Appendix A
found: 2026-12-26
---

## Statement

PROVED. Let the common control $p\in[0,P]$ admit every gross input $q\in[q_-(p),q_+(p)]$, with continuous bounds equal at $P$. Let $q_-(0)=0$, $q_- - p$ strictly increasing, and let a second device attain its maximum net contribution $R(p)$, continuous and strictly increasing from zero. Use the closed feasible set. In B the prescribed load is $y=q+r$ and cost $q$. In C it is $y=q-p$ and cost $y-r$, with $r\le R(p)$ in both. Put $L,U=q_\pm+R$ in B and $L,U=q_\pm-p$ in C, using the lower sign for $L$.

For $0<y\le\max U$ the minimum is $y-R(p_y)$. Up to $L(P)$ solve $L(p_y)=y$. Above $L(P)$ take the **largest** root of $U(p_y)=y$. This second regime uses the least efficient first device at that control.

## Why it works

CHECKED. At either root one can take $r=R$. Every smaller control pays strictly more since cost is at least $y-R(p)$. On the lower branch a larger control costs more in B by $q_-$ and is infeasible in C. On the upper branch continuity and $U(P)<y$ exclude every larger control, regardless of intervening folds.

## Limits

Decreasing performance per unit input does not imply increasing net contribution. For example $f(p)=2p-p^2$ on $[0,1]$ gives decreasing $f(p)/p$ and $R=f-p$ turning at $1/2$. If $0\le r\le R$ is filled, B then requires minimizing $\max(q_-,y-R)$ subject to that maximum being at most $\min(q_+,y)$. No check of the paper's cycle-specific bounds.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. An upper envelope in coupling would need a proved monotone saving and attainable endpoints. A bound on the free energy alone provides neither.
