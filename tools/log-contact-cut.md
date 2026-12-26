---
name: A logarithmic cutoff for paired contact costs
does: Selects finitely many labels while controlling a tail whose interaction costs grow with the selection.
use_when: Each discarded object has two exceptional scales and only a split pair is expensive.
kind: multiscale
field: Nevanlinna theory
status: proved
checked: Codex · Isolated and checked the threshold integral and the second finite truncation. Geometric contact estimates not verified.
source: https://arxiv.org/abs/2612.40979 §13 Proposition 13.3, equations (13.7)–(13.9), pp. 124–125
found: 2026-12-26
---

## Statement

**CHECKED** abstract form of the selection step **PROVED** in the paper. Let a countable family have summable nonnegative $E_i,\beta_i$ and finite scales $1\le W_i\le W_i'$. Suppose $0<A_i\le A_i'$, $W_i'/W_i=A_i'/A_i$ and $\sum_i\beta_i(A_i'-A_i)<\infty$. Put $U_\theta=\{i:W_i'\le e^\theta\}$. For each excluded $i$ let $c_i(T)\ge0$ be nondecreasing under inclusion of the selected set $T$ (not containing $i$). Assume
\[
 c_i(U_\theta)\le E_i+\beta_i A_i\,1_{\log W_i\le\theta<\log W_i'}\quad(i\notin U_\theta),
\qquad c_i(T)\le E_i+2e^\theta\beta_i\quad(i\in U_\theta\setminus T,\ T\subset U_\theta).
\]
For any prescribed finite subset and $\epsilon>0$ there is a finite superset $T$ with $\sum_{i\notin T} c_i(T)<\epsilon$.

## Why it works

**CHECKED.** Integrate just the extra costs in the first inequality over $\theta\ge0$. Tonelli bounds the result by $\sum\beta_i A_i\log(A_i'/A_i)\le\sum\beta_i(A_i'-A_i)$. Choose an arbitrarily large threshold with small extra cost, containing the prescribed labels and with small $E$ tail. Freeze this threshold before reducing $U_\theta$ to a finite set. Old costs only decrease and the new tail is now summable.

## Limits

There is no conclusion from $\sum\beta_i<\infty$ alone. The source pays irregular contacts separately and processes finitely many layers in order. A fixed cutoff chosen before estimating split pairs can be arbitrarily costly.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** For a multiscale deletion of exceptional blocks, look for two nested sizes per defect and a charge proportional to their difference after summing over locations. Test a defect of fixed physical extent translated to every fine lattice site. If the budget scales like $a^{-4}$ or one defect creates many unpaid intervals, this selection does not give a uniform error.
