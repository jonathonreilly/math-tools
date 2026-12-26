---
name: Every-size lower bounds by enumerating padded orders
does: Transfer an eventual worst-case lower bound across a reduction that realizes all target sizes in each length interval.
use_when: An algorithm could be fast on isolated orders missed by a single padding schedule.
kind: logic
field: Computational complexity
status: proved
checked: Codex checked the length quantifiers, the fallback argument and the strict exponent margins.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Unconditional-time-lower-bounds-for-Weisfeiler-Leman-equivalence-September-25-2026/paper.pdf §§5–6, diagonal language, prescribed orders and cutoff procedure
found: 2026-12-26
---

## Statement

PROVED for the graph reduction. CHECKED general form. Let $H$ be decidable in a fixed deterministic model. Every correct decider has worst-case time $>L(m)$ at **every sufficiently large** length $m$, with its own threshold. Give each large $m$ a finite enumerable list $I_m$ of target sizes whose union after removing any finite prefix contains all sufficiently large sizes. For every $m$-bit word and each $n\in I_m$ let there be a uniform reduction to a valid target input of size exactly $n$ with correct answer decoding.

For a correct target decider $A$ suppose a single source machine can, on all sufficiently long words, try these reductions and simulate $A$ up to $b(n)$ steps each, returning the first decoded completion, or reaching a fallback, within $L(m)$ steps including overhead. Then for all sufficiently large $n$ the worst-case time of $A$ at size $n$ exceeds $b(n)$. A length-dependent cutoff at least $b(n)$ throughout $I_m$ also suffices.

## Why it works

CHECKED. Use the original decider of $H$ for fallback and finitely many short lengths. The resulting source machine is correct even on lengths where every trial times out. If a single $n\in I_m$ is fast on every valid target input, every word of that length finishes before fallback. This contradicts the source lower bound once $m$ passes that fixed machine's threshold. Discard the finite prefix of lists.

PROVED. With integer $s\ge1$ encode a deterministic one-tape machine in a self-delimiting prefix of a binary word. Reject malformed prefixes. Accept a valid word iff the named machine fails to accept that **whole** word within $m^s$ steps. Any correct one-tape decider exceeds the cutoff on every word bearing its own prefix. A padded prefix exists at every large length. The paper builds a decider in time $O_s((m+m^s+2)^{20})$.

In the application take $r=k$ or $k-1$ according to the refinement convention, $s=\lfloor r/1000\rfloor$, $p=\lfloor s/1000\rfloor$, $I_m=[m^{20},(m+1)^{20})\cap\mathbb N$. For large fixed $k$, time $m^p$ covers $n^{10^{-9} k}$ throughout the interval. The one-tape cost before fallback is $O_{A,r}(m^{760+12p})=o(m^s)$. The proof constructs each padded pair as connected diameter-at-most-two graphs.

## Limits

CHECKED. Fast average time or a single fast input per size need not cover even one entire source length. The simulator bound must apply to the prefix ending before fallback. The proof allows a different fixed algorithm per $k$. I did not check all details of the graph compiler or RAM simulation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The finite-volume question asks for the existence of a good scale or subsequence. There is no reduction of a computation at every input length to Wilson data.
