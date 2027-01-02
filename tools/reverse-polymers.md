---
name: Changing sides for near-full closures
does: Exchange sides of a bipartite hard-core sum while retaining the exact volume imbalance.
use_when: Expansion degenerates near a whole phase and counting its holes may be cheaper.
kind: counting
field: Statistical combinatorics
status: proved
checked: CHECKED the pair count and the sign of the imbalance by hand.
source: https://arxiv.org/pdf/2612.37176v2 §6, Lemma 6.1, p. 25
found: 2026-12-28
---

## Statement

PROVED. In any finite bipartite graph on $X,Y$ set $[A]=\{x\in X:N(x)\subset N(A)\}$ for $A\subset X$. Let $\mathcal C$ contain all nonempty $D\subset Y$ connected by the relation of sharing a neighbor and with $|N(D)|<|X|/2$. Then
$$\sum_{|[A]|>|X|/2}2^{-|N(A)|}
\le 2^{|X|-|Y|}\exp\left(\sum_{D\in\mathcal C}2^{-|N(D)|}\right).$$

## Why it works

CHECKED. Multiply by $2^{|Y|}$ to count pairs with $B\subset Y\setminus N(A)$. Since $N(Y\setminus N(A))=X\setminus[A]$, each such $B$ has small neighborhood. Forget the closure condition and sum over $A$ first, giving $2^{|X|-|N(B)|}$. Components of $B$ have disjoint neighborhoods. Drop compatibility and bound the product of one plus each weight by its exponential.

## Limits

If the reversed activities are not small or $X$ is larger, the estimate can be vacuous. The subsequent estimates of the full polymer sum are not checked here.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. A two-phase defect encoding needs a positive hard exclusion and the correct imbalance. A signed spin-network amplitude cannot simply be counted this way. No such encoding established.
