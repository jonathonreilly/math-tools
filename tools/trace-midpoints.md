---
name: Midpoint obstruction for products of quadratic traces
does: Force many exceptional products if a trace set is additively covered by a larger product set.
use_when: Most entries of an alleged sum-product example are traces of powers of one positive unit.
kind: counting
field: Additive combinatorics
status: proved
checked: Codex checked the initial two indices, sum uniqueness and the midpoint count
source: https://hexagonmath.org/2612.05895v1 appendix A, norm calculation and sums of traces lemma
found: 2026-12-22
---

## Statement

PROVED. Let $\epsilon>1$ be a real quadratic algebraic integer unit of norm one. Write $\tau_j=\epsilon^j+\epsilon^{-j}$ for $j\ge0$. If a finite set $T$ of these numbers is contained in a finite set $V$ of positive integers with $T+T\subseteq VV$, then
\[
 |V(V\setminus T)|\ge\lfloor |T|^2/4\rfloor .
\]

## Why it works

CHECKED. The integer $\tau_1\ge3$, and $\tau_{j+1}=\tau_1\tau_j-\tau_{j-1}>2\tau_j$ for $j\ge1$. A pair sum identifies its largest index if that index is at least two. The three initial sums $4,2+\tau_1,2\tau_1$ are distinct. Thus all unordered pairs, including doubles, give distinct sums. Since $\tau_i\tau_j=\tau_{i+j}+\tau_{|i-j|}$, a sum lying in $TT$ must have the midpoint of its indices in the index set. The $j$th of $k$ ordered indices can be midpoint of at most $\min(j,k+1-j)$ such pairs. Subtracting the sum of these bounds from $k(k+1)/2$ gives the claim.

## Limits

The pairing uses a single unit and nonnegative indices. The paper first forces a common quadratic field from a conic and forces norm one by an algebraic integer norm bound. I did not audit that structural reduction.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No immediate use. SU(2) traces on a circle share the product identity but lack growth and unique pair sums.
- Sum-product conjecture (2026-12-22). ARGUED · A test on trace-structured candidates only. No reduction of general sets to this class is known here.
