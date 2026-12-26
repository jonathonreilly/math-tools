---
name: Pinned boundary bounds for zero forcing
does: Counts initial sets trapped by a boundary using path or cycle independence coefficients.
use_when: One wants a coefficientwise lower bound and a stopped witness may be highly nonunique.
kind: counting
field: Graph theory
status: proved
checked: CHECKED by Codex on paths, the one-pin triangle and the cut-vertex recurrence.
source: https://hexagonmath.org/2612.08205v1, §2 Boundary lemma, §§4–8 on its induction
found: 2026-12-26
---

## Statement

PROVED. In a finite connected loopless multigraph $X$ with $n\ge1$ vertices, give $u$ an integer $b_u\ge0$ pins and require $\deg u+b_u\ge2$ including multiplicities. A set $S$ is stopped when $b_u+e(u,V\setminus S)\ne1$ for every $u\in S$. Count each subset $B$ contained in some stopped set once in $J(t)=\sum_B t^{|B|}$.

With at least two pins in total, $J$ dominates $I_n$ coefficientwise. With one pin it dominates $C_n$, and dominates $I_n$ if the graph is simple and every unpinned vertex of degree two is a cut vertex. Here $I_0=1,I_1=1+t,C_1=1,C_2=1+2t$ and both sequences continue by $A_j=A_{j-1}+t A_{j-2}$.

## Why it works

Fixing a vertex white deletes it and converts all incident edges to pins. Count these witnesses separately from sets containing that vertex initially, where it is deleted without pins and its stopping condition is checked separately. The two classes of initial sets are disjoint even if some witnesses are missed. CHECKED at an unpinned degree-two cut in the simple one-pin case, whitening it or initially including it with both neighbors white yields $I_a I_b+tI_{a-1}I_{b-1}=I_{a+b+1}$ by splitting a path. The full induction needs the weaker one-pin bound. At a pendant triangle with one bridge, deleting the triangle gives the two contributions $(1+2t)J_{D^+}+tJ_D$, where $D^+$ receives one new pin at the bridge endpoint. The paper recovers deficits using sets extendible across that endpoint.

## Limits

CHECKED on a path pinned once at each end, adjacent blue vertices propagate to a violation at the boundary, and independent sets are stopped. On a triangle with one pin only the empty set and singletons are admissible, losing the quadratic coefficient. I did not recheck the full pendant-triangle case analysis or replay the reported formal work.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no immediate use. A unique remaining white edge drives this dynamics. Wilson integration involves representation labels and cancellation, so the stopping rule would first need a valid replacement.
