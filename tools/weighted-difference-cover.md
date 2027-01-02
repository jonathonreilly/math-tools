---
name: Nested lower bounds for weighted difference covers
does: Bound the remaining cost of a geometric packing search by a one-dimensional recursion with threshold pruning.
use_when: New lines cost as much as the largest outstanding separation they serve.
kind: computation-to-proof
field: Discrete geometry
status: proved
checked: CHECKED by hand both directions of the recursion and the nested bound. The search and Lean archive were not replayed.
source: https://hexagonmath.org/2612.09467v1 §§2–4, Lemmas 4–8, pp. 4–6
found: 2026-12-29
---

## Statement

PROVED. Fix integers \(n\ge1,M>2n\), occupied \(X\subset\mathbb Z/M\). Missing distances are \(1\le j\le n\) absent among pairs of \(X\) modulo sign. Give each outside point a weight in \(\{0,\ldots,n\}\). Require every missing \(j\) to occur between two points in \(X\cup\{w\ge j\}\). Let \(C(X)\) be the minimum sum. If nothing is missing it is zero. Otherwise for largest missing \(k\),
\[
 C(X)=\min_{a\bmod M}\{k|S_a\setminus X|+C(X\cup S_a)\},\qquad S_a=\{a,a+k\}.
\]
At each \(t=1,\ldots,n\), let \(r_t\) count missing distances at least \(t\), and \(c_t(x)\) count those realized between outside \(x\) and \(X\). Let \(\ell_t\) be the least \(m\) with \(\binom m2+\sum_{j=1}^m c_{t,(j)}\ge r_t\) in descending order. Then \(C(X)\ge\sum_t\max_{u\ge t}\ell_u\).

## Why it works

CHECKED. A realizing pair for \(k\) pays at least \(k\) per new endpoint. Conversely these endpoints assigned \(k\) can be used freely for every remaining missing distance. The threshold count of active points is nonincreasing in \(t\), and \(m\) active points supply at most the displayed number of distances. Sum the nested counts. PROVED in the application, each new vertical line must pay at least the longest side assigned to it. Add the analogous horizontal lower bound to existing edges. Reduction modulo \(M\) cannot increase union size.

## Limits

Old lines are treated as free. Row and column optima may be incompatible. A torus lower bound needs a planar witness for sharpness. Symmetry pruning must preserve the budget.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Distinct winding distances in a Wilson expansion do not by themselves carry a positive additive cost.
