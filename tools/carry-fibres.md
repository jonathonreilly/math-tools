---
name: Tight carry bounds by cross-fibre shrinkage
does: Bound the size of a family whose distinct pair sums each generate exactly one base-p carry.
use_when: A digit recursion loses an additive one on both branches unless extremal fibres force extra exclusions.
kind: counting
field: Extremal number theory
status: proved
checked: CHECKED the self-pair induction, saturation witness and end cases by hand.
source: https://hexagonmath.org/2612.08240v1 Four Inductive Ingredients and Inductive Assembly and Sharpness
found: 2026-12-26
---

## Statement

PROVED. Let $p=2h+1$ be an odd prime and $k\ge1$. Among subsets of $[0,p^k)\cap\mathbb Z$ with $v_p\binom{x+y}{x}=1$ for all distinct pairs, the maximum size is $1+h(h+1)^{k-1}$. The same carry statement works in odd base without primality. Take all words with top digit $>h$ and remaining digits $\le h$, plus $hp^{k-1}$.

## Why it works

CITED Kummer converts valuations to carry counts. CHECKED induction. For $k$ digits put $M=h(h+1)^{k-1}$. Carry-free sets have size at most $(h+1)^k$ by folding each digit $u$ to $\min(u,p-u)$. With initial incoming carry one and no outgoing carries, at most one word has units digit $\ge h$, and each smaller digit allows $(h+1)^{k-1}$ words. The bound is $M+1$, or $M$ if self-pairs count too.

In a $(k+1)$-digit family split units at $h$. A low fibre and a high fibre over any fixed two quotients never straddle the threshold for the units carry. Otherwise the same quotient pair needs one carry without input and zero with input, violating monotonicity. Thus the fibre sizes sum to at most $h+1$. For the self-pair version the low quotients have size at most $M$ by induction and each fixed high digit permits at most $M$ quotients by the incoming test. Each low fibre of span $s$ forbids $s$ high digits globally. With $u$ high digits present this gives at most $(h+1-u)M+uM$. The one-digit self bound is $h$.

For distinct pairs only, the low quotient count is at most $M+1$, of which at most $M$ have repeated fibres by the self bound. Write $w$ for maximum high fibre size, zero if absent. If there are at most $M$ high quotients, sum $(h+1-w)M+1+wM$. Otherwise the incoming bound is saturated. That set contains zero (no units digit $p-1$ is possible, so zero could be added) and blocks every quotient with any digit $>h$ by some incoming carry, using itself if present. A low fibre over such a quotient can contain neither 0 nor $h$ by testing those two witnesses. Thus its size is at most $h-w$. This applies to every repeated low fibre. For $w<h$ the sum is at most $hM+1+w$. For $w=h$ only all-low quotients survive on the low side and at most one can occur. Both suffice since $w\le h\le M$. The one-digit distinct bound is $h+1$.

## Limits

The construction need not be unique. A carry count in composite base is not the stated valuation. The even base lacks this symmetric partition. CHECKED separately by direct binomial valuations and maximum clique search in work/checks.py. The sizes for $(p,k)=(3,3),(3,4),(5,2),(7,2)$ are $5,9,7,13$ respectively. No replay of the source formalization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no carry recursion for transfer weights.
- Higher exact valuations in Pascal's triangle (2026-12-26) — ARGUED test the same low/high split with extra carry states. An extremal incoming set omitting zero would break the final shrinkage.
