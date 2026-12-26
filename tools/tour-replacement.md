---
name: Charging one-coordinate replacements to disjoint tour arcs
does: Control the sum of reconnection costs for many different anchor sets using one reference walk.
use_when: Each replacement changes the whole optimal solution but preserves every other request and its penalty.
kind: bound
field: Metric online algorithms
status: proved
checked: CHECKED the disjoint interval argument and the factor of two from reversing a walk.
source: https://arxiv.org/pdf/2612.40366v1 Definitions 3.5–3.6 and Lemma 3.7, §3.2, pp. 11–12
found: 2026-12-26
---

## Statement

**PROVED** in the following finite metric setting. Requests $x_i$ have nonnegative penalties $w_i$ and a depot $r$. For each input choose anchors $R$ containing $r$. Suppose for any walk of length $t$ from an anchor visiting a collection of unanchored requests, their total penalties times $\lambda\ge1$ are at most $2t$. For each $i$, let $R_i$ be the anchors on an input with only request $i$ replaced. Against any closed depot tour of length $C$ serving indices $S$,
\[
\sum_i \min\{w_i,2d(x_i,R_i)\}
 \le (2+2/\lambda)C+\sum_{i\notin S} w_i .
\]
An absent request can be assigned zero charge. An optimal prize-collecting tour with penalties scaled by $\lambda$ supplies anchors because adding the walk and its reverse cannot improve that tour.

## Why it works

**CHECKED.** Order served requests on the tour, breaking ties at repeated locations. At the next uncharged index $j$, walk forward to the first later request anchored in $R_j$, or the terminal depot. Pay at most twice the arc length for $j$. Every strictly intermediate request is unchanged on input $j$ and unanchored there. Walking backwards pays their *penalties* at rate $2/\lambda$. These dominate their individual charges even though each uses a different anchor set. Resume at the excluded endpoint. Arc interiors are disjoint, including zero-length ties.

## Limits

Reversal needs symmetry or a separate return-cost estimate. Local optimality only against single requests does not give the walk hypothesis. I did not check the polynomial-time approximation subroutine.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. Reconnecting a surface defect can change an entire boundary rather than a single request. Check whether every intervening defect is unchanged before using an arc budget.
