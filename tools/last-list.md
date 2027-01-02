---
name: Removing alternating factorial tails by a last-list restriction
does: Turn an alternating sum of shifted Stirling or Lah numbers into a positive count and a one-step recurrence.
use_when: The coefficient of the current column is affine in its index and the signed tail starts at a fixed column.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED here, cancellation and insertion counts for both recurrences
source: https://arxiv.org/pdf/2612.36418 §3, Thms 3.6 and 3.8, pp. 8–11
found: 2026-12-27
---

## Statement

PROVED. Fix $r,m\ge0$ integers. Let $A_{nk}$ count partitions of $[n+r]$ into $k+r$ nonempty parts with the first $r$ elements separated. Parts are either all sets (Stirling) or all internally ordered lists (Lah). Order the parts by increasing minima. Put
$$U_n=\sum_{k=m+1}^n(-1)^{k-m-1}(k-m-1)!\,A_{nk}.$$
For $n>m$ this counts objects in column $m+1$ whose last part is a singleton in the set case, or begins with its minimum in the list case. In both cases $U_m=0$ and
$$U_{n+1}=A_{n,m}+(b_n+m)U_n,\quad b_n=r\ \text{or}\ n+2r,\quad n\ge m.$$

## Why it works

CHECKED. Insertion of the new maximum gives $A_{n+1,k}=A_{n,k-1}+(b_n+k)A_{nk}$. Shift the first sum by one. The factorial weights obey $w_{k+1}=-(k-m)w_k$ so only $b_n+m$ survives, plus the boundary term. Combinatorially a new last singleton is always allowed. Otherwise avoid the last set, or avoid exactly the front slot of the last list. Removing the maximum gives the inverse.

## Limits

The order by minima and the convention of $r$ extra distinguished elements matter. Arbitrary alternating tails need a new weight recurrence. I did not verify the further Cauchy polynomial identities.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. An alternating connected expansion would first need this precise insertion recurrence including its boundary term.
