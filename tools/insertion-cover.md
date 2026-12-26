---
name: Blocking every insertion by interval witnesses
does: Lift a single forbidden insertion rank to arbitrarily large non-pure complexes of pattern-avoiding words.
use_when: An extension must add one missing label and a fixed subsequence can block many slots.
kind: counterexample
field: Permutation patterns
status: proved
checked: CHECKED by scan author in Lean 4.37.1 with no axioms for the finite Boolean test and by hand for the rank lift.
source: https://arxiv.org/pdf/2612.40442v1 §3 Theorem 1 and Corollary 2, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. Order injective words on $[n]$ by subsequence and exclude occurrences of a prescribed permutation as relative ranks. If a length-$m$ avoider on $[m+1]\setminus\{j\}$ cannot accept $j$ in any slot, then for every $n\ge m+1$ the complex has a maximal length-$m$ word. For patterns of length at least two there is also a full-length monotone avoider. For $325614$ take $m=14,j=10$ and
\[
 (5,2,9,7,4,1,11,3,12,6,14,15,8,13).
\]

## Why it works

CHECKED. Count slots by the number of preceding letters. Keep the five old letters of a witness fixed. For slots 0–2 use $(10,9,14,15,8,13)$, 3–5 use $(5,2,9,10,1,6)$, 6 use $(5,4,10,11,3,6)$, 7–10 use $(11,10,14,15,8,13)$, and 11–14 use $(9,7,11,12,6,10)$. Each has the required relative order. [Lean test](../work/2026-12-25/b08/Insertion.lean) searches increasing positions with values satisfying $e<b<a<f<c<d$. It checks avoidance before insertion and occurrence at every slot. Receipt.

To lift, shift all old letters above $j$ up by $n-m-1$. Every missing letter now has rank $j$ among the old letters plus itself. Any larger extension would contain a one-letter extension.

## Limits

Only the concrete Boolean predicate was kernel-checked. Its interpretation and the general lift are hand arguments. The paper's exhaustive minimality search over other permutations was not replayed.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use seen. Insertion order and relative ranks have no identified counterpart for the pressure difference.
