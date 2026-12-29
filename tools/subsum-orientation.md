---
name: Orienting all subsums at a prime power
does: Splits lists into boundedly many pieces so one signing retains the largest additive order in every subset up to a fixed factor.
use_when: Cancellation at tied valuations ruins simultaneous control of many partial coefficients.
kind: algebraic
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — checked the digit window, the last cluster and the prime dependence.
source: https://hexagonmath.org/2612.09620v1 §7, orientation at a single prime, and §8, aligning signs
found: 2026-12-28
---

## Statement

PROVED. Fix $n\ge1$, $D=(2n)^n$, prime power $p^a$. Each of $n$ lists in $\mathbb Z/p^a$ has constant additive order $m_j$ within that list. Partition each into at most $3^D$ pieces. For each choice of one nonempty piece per list one can fix signs $\epsilon_j$ such that every selection from these pieces satisfies
$$o\left(\sum_{j\in J}\epsilon_j z_j\right)\ge D^{-n}\max_{j\in J}m_j$$
for all nonempty $J$. For $p>D$ replace $D^{-n}$ by 1.

## Why it works

Ignore zero lists. Sort valuations $b_j$ and cut at gaps at least $A$, the least positive integer with $p^A>D$. In a cluster $[b_-,b_+]$ put $B=b_+-b_-+A$. If $b_-+B>a$ all its orders are already at most $D^n$. Otherwise divide each entry by $p^{b_-+B}$ as a fraction modulo one. Record, for each multiplier 1 through $D$, the sign of its centered value if of modulus in $(0,1/(2n))$, zero otherwise. Pigeonhole $D+1$ simultaneous multiples into $D$ or fewer cubes, using one representative per chosen piece. Each order exceeds $D$, so no selected small value is zero.

CHECKED. Orient each piece by its recorded sign at the common multiplier. Every subsum in the first cluster it meets stays strictly between zero and one after scaling. Later clusters vanish at this precision. Since $B-1\le n(A-1)$, $p^{B-1}\le D^n$. For $p>D$ the clusters have width zero.

## Limits

This argument is local to a prime. Local signs glue up to one sign per prime on a forest of prime–list incidences by propagation from roots. A cycle can obstruct gluing. For example 1 and 6 mod 35 have sum of order 5 and difference of order 7. No height assumption is used here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. The signs of Wilson expansion coefficients are constrained by the model.
