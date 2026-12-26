---
name: Three terminal letters encode subtractive reachability
does: Use word periods with one common prefix to express the terminal value of a ternary subtraction algorithm.
use_when: An unbounded descent must be witnessed by fixed existential word and length constraints.
kind: logic
field: Combinatorics on words
status: proved
checked: CHECKED by Codex for reconstruction in both length regimes, ties and binary decoding
source: https://arxiv.org/pdf/2612.41401 · §2 Lemmas 2.1, 2.3–2.7 and Proposition 1.7, pp. 4–8
found: 2026-12-26
---

## Statement

**PROVED.** On a positive integer triple $p=(p_a,p_b,p_c)$ keep the leftmost minimum and subtract it from the other two entries, repeating until some entry vanishes. For $h\ge1$ termination at $(h,0,0)$ is equivalent to all of the following. Each $p_x$ is divisible by $h$, $n=(\sum p_x-3h)/2$ is a nonnegative integer divisible by $h$, and some word $u$ of length $n$ makes $ux^h$ have period $p_x$ for each of three distinct letters $x$. A period $k$ means agreement at every pair of positions distance $k$, vacuous for $k$ at least the length.

## Why it works

**CHECKED.** Work first at $h=1$. In a nonterminal witness a tied minimum $k\le n$ would prescribe two letters at position $n-k$ (zero based). For unique minimum $k=p_x$ delete the last $k$ letters from $u$ to get $v$. The period of $ux$ makes $vx$ a prefix, and $v$ is also a suffix of $u$. Thus comparing positions in $uy$ distance $k+r$ apart is exactly the period-$r$ test in $vy$ for $y\ne x$. Reverse by taking $u=v x^{k-|v|} v$ if $|v|<k$, otherwise $v x$ followed by the last $k-1$ letters of $v$. The all-one triple uses the empty prefix. Scale by repeating each letter $h$ times, and reverse by taking every $h$th letter. Backward subtraction steps show the divisibility conditions are necessary.

**PROVED** encoding. A period $k$ of $W$ is equivalent to $WB=AW$ with $|A|=|B|=k$. A word commuting with $b^{h-1}a$ is a power of it since the final letter occurs once. This enforces divisibility on lengths of auxiliary words. Use commutation with a single letter for unary powers. For binary encoding replace letters by distinct two-bit blocks, use doubled-length variables in word equations and original lengths in arithmetic. Decode the unused fourth block to any letter. Even lengths guarantee alignment.

## Limits

The markers must be distinct before coding. A unary alphabet collapses word equality to length equality. I did not formalize the full undecidability reduction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No apparent use for a quantitative estimate. This concerns expressibility of unrestricted word constraints.
