---
name: Encoding a triple system by one balancing equation
does: Makes the prescribed triples exactly the zero-sum triples of a bounded integer covariate with total zero.
use_when: Each required triple has a private vertex and unused vertices are available.
kind: construction
field: Combinatorial design
status: proved
checked: CHECKED by Codex — verified the spare bound and the carry-free recovery of both indices.
source: https://hexagonmath.org/2612.09637v1 §§4–5, place allocation and scalar balance lemmas
found: 2026-12-28
---

## Statement

PROVED. On $M\ge5L+10$ labelled vertices let $L\ge1$ distinct triples each contain a vertex in no other triple. In polynomial time assign integers $x_i$ of absolute value at most $16M^4$, summing to zero, so that a three-element set has zero sum exactly when it is listed.

## Why it works

Select one private pivot per triple and an unused spare. With $B=4M^3$ label free vertices by $B+i+2Mi^2$, $1\le i\le M$. Give each pivot minus its two companions' sum. Set the spare to balance the total. CHECKED. Free values lie between $B$ and $2B$, pivots between $-4B$ and $-2B$, and the pre-spare sum exceeds $(M-5L-1)B\ge9B$. Hence every zero triple has one pivot and two free vertices. Their index sum is recovered modulo $2M$ in $[2,2M]$, then their sum of squares and product fix the unordered pair.

## Limits

The spare must be outside all triples. Shared pivots can impose incompatible equations. This lemma gives the encoding only.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen for continuous gauge constraints.
