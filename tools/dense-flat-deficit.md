---
name: Contracting the intersection of nearly full hyperplanes
does: Compute the minimum total column rank loss by a small-rank rainbow packing.
use_when: Local row exchanges preserve every old column span unless the deficient span contains almost every label.
kind: local-to-global
field: Matroid theory
status: proved
checked: CHECKED by Codex. Checked the packing equivalence, rank drop and the final exchange count including the diagonal refund.
source: https://hexagonmath.org/2612.09660v1 §§2–3, local repair lemma and exact reduction theorem.
found: 2026-12-28
---

## Statement

PROVED. In a rank $n$ matroid on $nk$ distinct labels arranged in $n$ rows of $k$ labels, $4\le k\le n$, suppose girth $\ge n-q+1$, integer $q\ge2$, $n\ge11$ when $q=2$, $n\ge(q+1)(2q-1)$ otherwise. Intersect all hyperplanes missing at most $L=(k-1)(2q-1)$ labels to form $F$ (empty intersection gives the ground set). In $M/F$ let $d=n-r(F)$ and let $b$ be the maximum size of the union of $k$ pairwise disjoint independent sets, each using at most one label per row. Then $d\le q$, and
\[
\min_{\text{row permutations}}\sum_C(n-r(C))=kd-b.
\]
No prior partition into bases is needed.

## Why it works

CHECKED. At most $q+1$ such hyperplanes leave at least $nk-(q+1)L\ge n$ labels, hence rank at least $n-q$. Each strict intersection drops rank, so the full intersection meets the same bound. Maximizing the sum of contracted column ranks gives exactly $b$ by placing a packing and filling empty row slots. In each column the remaining discrepancy is $r(C\cup F)-r(C)$. If positive, extend a basis of $C$ together with a missing element of $F$ and delete that element. The resulting hyperplane misses more than $L$ labels. Thus local repair applies. It raises total rank without decreasing any contracted rank. Iterate at most $nk$ times.

PROVED repair recipe. For a deficient column $D=(x_i)$ mark as active each index removable without rank loss. At most $q-1$ are inactive. Some donor $B$ offers more than $q$ active indices $I$ with $b_i$ outside the span. A deficient donor permits a direct swap. For a basis let $S_B(z)$ be the positions replaceable by $z$, missing at most $q$ by girth. If all direct swaps fail, take $J$ of indices $j$ lying in $S_B(x_i)$ for more than $q$ choices of $i\in I$. Double counting gives $|J|\ge n-q(q+1)$. One can give $B$ either $c_j$ or $p_j$ from two spare columns $C,P$, choosing $i$ so that $j\in S_B(x_i)$ and $i\in S_B(w)$ for this gift $w$. Indeed after deleting $i,j$ and adding $x_i$ one spans exactly the hyperplane omitting $i$, which $w$ escapes.

If either spare can take $b_j$ directly at some such $j$ while preserving span, use it. Otherwise both are bases. Choose $(j,t)\in J\times[n]$ with $t\in S_C(b_j), j\in S_C(p_t)$ and, if $t\notin S_P(c_t)$, also $t\in S_P(c_j),j\in S_P(c_t)$. Exchange $C,P$ in row $t$, send $B$ to $C$ in row $j$ by a swap or, in the conditional case, the cycle $B\to C\to P\to B$. Swap $D,B$ at $i$. These are simultaneous. The same hyperplane test justifies both double replacements. CHECKED. If $f$ indices require the extra tests, the excluded count is at most $2q|J|+qn+qf-2(|J|+f-n)$, since the relevant diagonal pairs fail three times. Divide by $n|J|$ to get at most $(2q-2)/n+2q/|J|<1$ under the thresholds.

## Limits

ARGUED. At width three there may be only one spare. Intersecting all dense flats may itself be costly. I did not check the overlapping-label extension or algorithmic runtime.

## Tried on

- Rota's basis conjecture (2026-12-28) — PROVED use for large girth in the paper. ARGUED, open beyond it. Test first whether a donor has enough active positions when circuits are short.
- Yang–Mills (2026-12-28) — ARGUED, no use seen. Local lattice cycles already violate the near-full girth needed to make the exceptional rank small.
