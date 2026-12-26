---
name: Weighted branching by moving marks on flags
does: Lower-bound distinct face outputs by geometric means of normalized interval flag counts.
use_when: Choices along a maximal chain must be counted without collisions or a worst-case degree bound.
kind: counting
field: Polytope combinatorics
status: proved
checked: Reader checked backward recovery, the facet charging argument and telescoping. External central-symmetry estimate not checked.
source: https://arxiv.org/pdf/2612.40105v1 §§2–3, Propositions A–C, pp. 3–5
found: 2026-12-26
---

## Statement

PROVED. On a convex polytope of rank 4k (dimension 4k−1, k≥1) take a uniform complete face flag \(C_0=\varnothing,\ldots,C_{4k}=P\). Let \(u(A,B)\) be the number of maximal chains in [A,B] divided by the factorial of its rank difference, and \(F_{ij}\) the geometric mean of \(u(C_i,C_j)\). Mark any 2k of the last 3k steps. Start at the empty face. At a mark i move to any cover inside C_i but outside C_{i−1} in the sense of not being contained there. Otherwise stay. The geometric mean of the number of outputs is at least \(F_{0,k}F_{k,2k}\). Thus the nonempty face count N is at least \(\binom{3k}{2k}F_{0,k}F_{k,2k}\).

## Why it works

CHECKED. Covers span the interval, and intersecting the output with successive flag faces recovers all choices and marks. To move the next mark i back to the first unfilled t, condition on A=C_{t−1}, Y=C_i and the upper flag. Give each relative vertex v weight w_v equal to its completion count. Before moving one has \(Z_B=\sum_{v\not\le B}w_v\) choices for the penultimate facet B, afterwards w_V for first vertex V. Put \(c_v=\min_{J\not\ge v}Z_J\) over facets. Flip each intermediate face to its diamond partner from top down. This permutes flags and produces a first vertex outside the old B, so GM(Z_B)≥GM(c_V). For H=C_q with t≤q<i of relative rank s, successively intersect H with the cheapest facet missing the current face. Deleted vertices have c_v equal to this price, hence \(\sum_{v\le H}w_v/c_v\le s\). Conditional on H the chance of V=v is \(u(v,H)/(su(A,H))\). AM–GM gives a gain ≥\(F_{t-1,q}/F_{t,q}\). Use q=k on the first k moves and q=2k thereafter. The factors telescope and the final marking has one output.

## Limits

Requires the diamond swaps and relative face structure. To combine with the dual estimate, three internal cuts A<B<D cost at most N² possibilities. A maximal X≤D with X∩B=A has X∨B=D since otherwise one could extend X by a cover outside X∨B. Hence (B,X) recovers all three.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no physical transfer seen. The lattice of subsets of a Wilson surface lacks the required multiplicity gain.
- Kalai’s 3^d conjecture and Bárány’s flag question (2026-12-26) — ARGUED, open. Test whether several marking families can share the same face charge after conditioning on the middle face.
