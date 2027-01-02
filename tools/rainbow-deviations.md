---
name: Deviation counts for simultaneous recoloring
does: Bound the loss from correcting all cross edges of a four-part rainbow template without double-counting gains.
use_when: Counting one edge at a time fails because several wrong edges can cancel on a triangle.
kind: counting
field: Extremal graph theory
status: proved
checked: Local cases and cancellation of same-row pairs by Codex
source: https://hexagonmath.org/2612.07917v1 § From approximate to exact structure, Correcting the crossing edges, correction lemma at θ = 0
found: 2026-12-26
---

## Statement

PROVED. Color the edges of a complete graph on $N$ vertices by the three nonzero elements of $\mathbb F_2^2$. Assign each vertex a label in that group. Keep internal colors and replace every crossing color by the sum of the end labels. Let $T,T_0$ count rainbow triangles before and after. At each vertex $v$ let $a$ be its class size and $q_j$ its internal degree in color $j$. The deviation of an edge is color plus both labels. Count crossing edges at $v$ of deviation $j\ne0$ by $u_j$. Only two outside classes are possible for each $j$ (the third would give color zero). Let $\Delta_j$ be the difference of their counts and $w=\sum_j u_j$. Then
$$T-T_0\le\sum_v\left[\tfrac12(w^2-\|\Delta\|^2)-(N/2-a)w+q\cdot u\right].$$

## Why it works

A triangle is rainbow iff its deviations sum to zero. For three distinct classes let $k$ count wrong edges and $h$ count equal-deviation pairs of wrong edges. CHECKED. The negative indicator of a spoiled triple is bounded above by $-k+\binom k2+h$, exact for $k\le2$, nonnegative on the right for $k=3$. Split the linear cost between endpoints. At one vertex let $S$ count pairs of wrong edges to the same class with distinct deviations. Among all $\binom w2$ pairs, discard same-class pairs, then add equal-deviation pairs in distinct classes. For deviation counts $b,c$ the adjustment $bc-\binom b2-\binom c2=(b+c-(b-c)^2)/2$ gives $(w^2-\|\Delta\|^2)/2-S$ in total. Two-class rainbows with both cross edges wrong use at most $S$ pairs. Those with one wrong edge need an internal edge of matching deviation, costing at most $q\cdot u$.

## Limits

This bound need not be negative. The paper also interpolates with a second count and uses minimum rainbow degrees. CHECKED independently on all 10,935 choices of partition and coloring of $K_4$ up to class renaming, with 5,369 equalities ([script](../work/2026-12-25/b20/finite-checks.py)). Its flag certificates and larger finite cases were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The three nonzero colors and exponent-two addition are essential. Center parity alone does not implement this count.
