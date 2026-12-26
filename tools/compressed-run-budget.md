---
name: Optimal cuts on compressed cyclic words
does: Compute the minimum feasible maximal segment length without expanding a repetition grammar.
use_when: Independent paths are separated by free cuts and every other cut consumes scratch.
kind: counting
field: Parallel algorithms
status: proved
checked: CHECKED by Codex for cyclic joins, one-mark words and the cycle discontinuity
source: https://arxiv.org/pdf/2612.41375 · §6, (11)–(17), Theorems 4–5, pp. 16–19
found: 2026-12-26
---

## Statement

**PROVED.** A finite acyclic grammar with $P$ records uses real or virtual leaves, concatenation and positive integer repetition. Each root denotes a cyclic word with a positive integer multiplicity. Virtual leaves are deleted and separate open runs. Assume no adjacent virtual leaves cyclically, at least one real edge, and no identity moves among real leaves. With one simultaneous staging round, each open path has a free start. Splitting a closed cycle requires staging every segment start, leaving it whole costs nothing. For budget $B\ge0$, the smallest possible longest segment is found in $O(P\log(1+C_*))$ word operations with all counts fitting words, $C_*$ the longest real component.

## Why it works

For trial integer $t\ge1$, an open run of length $n>0$ costs $f(n)=\lceil n/t\rceil-1$. An unmarked cycle costs zero for $n\le t$, otherwise $\lceil n/t\rceil$. Balanced cuts achieve these lower bounds. At each node store length, whether marked, maximal real prefix $a$ and suffix $b$, and cost $Q$ for runs enclosed by marks. Unmarked nodes have both lengths equal to total length and zero cost. A mark alone has zero lengths and cost.

**CHECKED.** If both children have marks, add their costs and $f(b_L+a_R)$ and keep the two exterior lengths. With just one marked child extend the appropriate outside length. Repeating a marked child $k$ times costs $kQ+(k-1)f(b+a)$ with unchanged outer lengths. Close a marked root by adding $f(b+a)$ once, even for a single mark. Multiply by multiplicities. One traversal using maxima gives $C_*$. Binary search for the first $t$ whose total cost is at most $B$.

## Limits

For a cycle of length $t+1$ the cost is two, not one. At a staged boundary the preceding segment must not read the destination's old value during execution. Multi-round scratch reuse lies outside the model. I did not test payload code.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No evident use unless a relevant combinatorial expansion already has a short grammar and separable costs.
