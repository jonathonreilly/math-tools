---
name: Stability of tournament sorting under shared priorities
does: Control expected Kendall movement by the number of changed comparisons times an iterated logarithm.
use_when: A sequence of approximate pair orientations must be rounded consistently over time.
kind: bound
field: Dynamic approximation algorithms
status: proved
checked: CHECKED the endpoint charges and the scalar recursion for deletion by hand.
source: https://arxiv.org/pdf/2612.36378v1#page=12 PDF pp. 12–15, §4, shared priorities, scalar estimates, deletion and one-arc-flip lemmas
found: 2026-12-28
---

## Statement

**PROVED.** Let $f(x)=1+(x-1)/(e-1)$ on $[1,e]$ and $f(x)=1+f(\log x)$ above $e$. For tournaments $H,H'$ on the same $n\ge2$ labels use one uniform priority permutation for both. Always recurse on predecessors of the earliest pivot, emit it, then recurse on successors. The expected number of pairs in opposite order is at most $68 f(n)$ times the number of arcs reversed. For deletion of a vertex of smaller in/out degree $k$ on $m$ labels, compare the old order restricted to survivors with sorting survivors using restricted priorities. Expected discrepancies are zero for $k=0$ and otherwise at most $\min(2m,32 k f(m/k))$.

## Why it works

**PROVED.** Reverse all directions if needed so the deleted vertex beats a set $B$ of size $k$ and loses to $A$. Write $J=\#(B\to A)+\binom k2$. If it pivots first, the expected crossing discrepancy is $\#(B\to A)$ by the rank identity. Bound internal errors in $B$ trivially and delete $B$ one vertex at a time for errors in $A$. The sum of smaller degrees in that sequence is at most $J$. Other pivots recurse only in the child retaining the vertex. Their summed remaining outdegrees equal $mk-2k-J$. Use concavity of the perspective $k f(m/k)$ to pool charges. For $m\ge16k$ their total child size is at most $2m^2/3$, giving with $x=m/k$, $y=J/(mk)$
$$(1-y) f(2x/(3(1-y)))+yf(1/y)\le f(x)-y/10.$$
The slack pays $y/32$. The coarse $2m$ estimate uses total child size at most $3m^2/4$ and at most $\binom{m-1}2$ discrepancies at a deleted pivot.

**CHECKED.** For the scalar inequality take the supporting line at $x$, put $u=\log x$, $\beta=f'_+(u)=xf'_+(x)$. Concavity gives $f(z)-\beta z/3\le f(3u)$ by splitting at $3u$. The saving per $y$ is at least $1-(\log3+1/e)/(e-1)>1/10$. For one flip with $s$ separating vertices, those $s$ pivots remove all disagreement. The two endpoint pivots each cost at most $1+s+32sf(n)$ by two deletions. Remaining pivots recurse. Averaging closes the factor 68, then telescope flips.

## Limits

At $y=0$ use continuity. Priorities must be shared and independent of the input tournaments. I did not check the time compression or derandomization.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen for pressure. Even iterated-logarithmic growth is a loss if charged at the cutoff scale.
