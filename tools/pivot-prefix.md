---
name: Opposite sorting for a minimum over prefixes
does: Split a min-plus query into two shorter queries while using each pivot-comparable word on just one side.
use_when: Within each family of binary slopes the signs of pairwise differences alternate few times.
kind: construction
field: Graph distance labeling
status: proved
checked: Codex verified local preservation of minima and sign variation, suffix offsets and the covering argument.
source: https://arxiv.org/pdf/2612.41099v1 pp. 3–4 and 7–15, Theorem 2.3, Lemmas 3.3–3.8
found: 2026-12-26
---

## Statement

PROVED. For binary words of length $d\ge1$ put $S_x(t)=\sum_{i\le t}x_i$ and $J(x,y)=\min_{0\le t\le d}(S_x(t)+S_y(t)-t)$. For any two lists $A,B$, suppose each $x\in A$ is coordinatewise comparable to a pivot $p$ having $r$ zeros. Sort $p$ by adjacent $10\to01$ swaps. Apply each swap to all of $A$, and sort that bit pair descending on each word of $B$. Denote resulting words by hats and split after $r$ into $L,R$. Then for $y\in B$,
\[
J(x,y)=
\begin{cases}
J(\hat x_L,\hat y_L),&x\ge p,\\
S_{\hat y}(r)-r+J(\hat x_R,\hat y_R),&x\le p.
\end{cases}
\]
Empty words have value zero. For each same-list pair, the sum of sign-change counts on the two blocks after deleting zeros is at most the original count.

PROVED. If each within-family count is at most two, even without a common pivot, two labels of $O(\sqrt d\log^{11}(d+2))$ bits suffice for a fixed decoder to return $J$ on any cross pair.

## Why it works

CHECKED. Only the prefix ending between the swapped bits changes. It can be a unique strict dip only for two copies of 01. Before the swap comparability forbids this in $A$, afterward descending order forbids it in $B$. Same-list sorting deletes opposite signs or preserves the nonzero sign sequence. The upper words now end in ones, the lower words start with zeros, giving the displayed offsets.

PROVED. Choose a central pivot by Hamming weight, set incomparable words aside, or bisect by position when too many are incomparable. Charge recursion to word length, squared list sizes and total pairwise sign changes (potential (5)). This gives $O(m\sqrt d\log^9(2dm))$ shared-key entries for two lists of length $m$. CHECKED. For $m$ uncovered pairs use their endpoints with repetitions. Discard endpoint lists costing over twice total cost divided by $m$. At least half the pairs survive. Any retained copy of a word serves all retained opposite words. Iteration numbers separate the keys across rounds.

## Limits

The exponent bound relies on the paper's recursion potential, which I did not verify in full. Arbitrary weights allow a strict dip without matching 01 patterns. In a bipartite disk graph, successive distances along the boundary change by one, and planar noncrossing gives the two-change condition.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A Wilson interface would need a log-sum over group labels. The transformation only preserves a minimum. With pivot and first word 10 and second word 10, the middle prefix changes from 1 to 0, changing that sum.
