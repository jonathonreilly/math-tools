---
name: Weighted edge deletion for a Mantel bound
does: Lift a quadratic bound on independent sets to every induced subgraph with the same additive constant.
use_when: Crossings have a triangle-free graph and the external loads of any crossing pair share one budget.
kind: counting
field: Discrete geometry
status: proved
checked: CHECKED by hand the deletion, floor arithmetic and geometric crossing test. See also the local Lean file for the numerical step.
source: https://arxiv.org/pdf/2612.36683v1 pp. 2–3 Lemma 1 and pp. 16–17 after Lemma 7
found: 2026-12-29
---

## Statement

PROVED in track notation. CHECKED abstraction. Let $G$ be a finite simple triangle-free graph, $K$ a nonnegative integer, $B$ constant and $s_v$ real vertex weights with $s_u+s_v\le K$ on every edge. Put $N(t)=\lfloor t^2/4\rfloor$. If
$$B+\sum_{v\in I}s_v\le N(K+|I|)$$
for every independent set, including the empty one, then for every $S\subseteq V$,
$$B+\sum_{v\in S}s_v+|E(G[S])|\le N(K+|S|).$$

## Why it works

CHECKED. Delete both ends of any edge in a set of size $v$. Each remaining vertex loses at most one incident edge. Including the deleted edge and both vertex weights costs at most $K+v-1$, exactly $N(K+v)-N(K+v-2)$ since the unfloored difference is integral. Stop at an independent set. In fact its slack plus the sum of unused pair budgets and counts of vertices adjacent to neither endpoint is the original slack.

PROVED application. In a planar unit contact drawing without triangles, continue across opposite sides of each rhombus. A track moves within an open $30^\circ$ cone about a fixed normal. Two crossings of a pair would put the chord in both cones although their axes differ by more than $60^\circ$ modulo $180^\circ$. Three pairwise crossings would require three such directions on a circle of length $180^\circ$. Use tracks joining exterior edges as vertices, crossings with defect-ending tracks as weights, $K=$ number of defect-ending tracks minus twice the number of defects, and $B=$ defects plus crossings between defect-ending tracks. Each defect is a bounded face longer than four.

## Limits

CHECKED. A triangle with zero weights and $B=K=0$ passes the independent tests and fails on three vertices. [Lean source](../work/2026-12-23/b13/LocalChecks.lean) and log cover the floor identity and the nonnegative integer induction step. The difficult geometric inputs are the pair budget (Lemma 2) and the independent-set test (Lemma 7, cutting at the largest load). I have not verified those inputs in full or replayed the external formalization.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. Three differently oriented sheets can meet pairwise. The planar angle exclusion has no evident counterpart.
- Unit distance problem (2026-12-29) — ARGUED untested for restricted drawings. A triangular contact cluster already kills the direct reduction.
