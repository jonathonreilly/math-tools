---
name: Linear attainment test for cyclic block gaps
does: Decide whether a point budget realizes the sum of the largest external lower bounds including a fractional last weight.
use_when: Only occupied integer blocks are specified and internal gaps may spoil a sharp bound.
kind: counting
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex the reachable-offset induction and the tied-cut argument.
source: https://arxiv.org/abs/2612.40001 §5 Theorem 4 pp. 10–11
found: 2026-12-26
---

## Statement

PROVED. Place \(N\) distinct integer points in \(m\ge1\) occupied cyclic blocks with offsets \(0,\ldots,B_i\), at least one per block, \(m\le N\le\sum(B_i+1)\). Starts are separated forward by \(D_i\ge B_i+1\), a full turn if \(m=1\). Write \(T_q\) for the sum of the largest \(\lfloor q\rfloor\) entries plus the fractional weight of the next, \(0<q\le m\), and \(g\) for all cyclic point gaps. Put \(L_i=D_i-B_i\), let \(h\) be the \(\lceil q\rceil\)-th largest \(L_i\), and cut **all** edges with \(L_i\ge h\).

On each resulting path of blocks \(1,\ldots,n\), start \(t=x=0\). For each edge \(i<n\), set
\[
 k=\left\lceil (D_i-h-x)_+/h\right\rceil,\quad
 y=\min(B_i,x+hk),\quad
 t\gets t+k,\quad x\gets\min(B_{i+1},y+h-D_i).
\]
Charge \(t+\lceil(B_n-x)/h\rceil\) to this path. Then \(\min T_q(g)=T_q(L)\) iff the total charge is at most \(N-m\). After cutoff selection the scan takes linear time.

## Why it works

CHECKED. Each tied edge can be given positive weight by an optimal selection, so equality forces every cut gap to its minimum, with adjacent offsets at the right and left extremes. Every other gap must be at most \(h\). On entering a block, the farthest possible last position using at most \(u\ge t\) extras is \(Z(u)=\min(B_i,x+h(u-t))\). No smaller budget works. To cross, require \(Z(u)\ge D_i-h\). Because \(Z(u)-hu\) never increases, the earliest affordable crossing maximizes final reach at any fixed budget. Pay for the terminal extreme and insert leftover points anywhere vacant, which only splits gaps.

## Limits

Free choice of integer offsets is essential. Coupled geometric constraints can prevent attainment even if this test passes. I did not replay the pentomino enumeration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No clear use for the Wilson pressure. Transfer eigenvalues are neither free integer sites nor cyclic ranks.
