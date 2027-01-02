---
name: Interleaving greedy deletions with rooted growth
does: Control the weight of every adaptively chosen surviving rooted cluster by a random sum of mean at most one.
use_when: A random order both deletes vertices and governs possible exploration paths.
kind: concentration
field: Randomized graph algorithms
status: proved
checked: Codex reconstructed the inverse shuffle and the probability factors by hand.
source: https://arxiv.org/pdf/2612.37215 §3.3.1, Lemma 3.7, PDF pp. 18–20
found: 2026-12-29
---

## Statement

PROVED. In a finite simple graph give root $v$ rank 1 and all other vertices independent uniform ranks in $(0,1)$. Process ranks through $a\in(0,1)$ in increasing order, deleting each still present vertex and its neighbors. In the residual graph sum over sets $S$ containing $v$ in which each other vertex has a higher-ranked neighbor in $S$. For deterministic measurable $\psi\ge0$ on $(a,1)$ with $b=\int_a^1\psi\le a$,
\[
 Z=\sum_S\prod_{u\in S-\{v\}}\psi(r_u),\qquad \mathbb E Z\le1
\]
with equality if $b=a$. Simultaneously for every such $S$ and any disjoint residual set $B$ whose members each have a higher neighbor in $S$, its product times $\prod_{u\in B}(1+\psi(r_u))$ is at most $Z$. An absent root gives $Z=0$.

## Why it works

CHECKED. List the early vertices $T$ in increasing order and the nonroot members $C$ in decreasing order. For fixed valid lists of lengths $k,l$ the contribution is $a^k b^l(1-a)^{n-1-k-l}/(k!l!)$ by symmetry of the integrand. At $b=a$ this equals the **sum** of the probabilities of their $\binom{k+l}k$ shuffles in a uniformly ordered Bernoulli-$a$ sample, each with denominator $(k+l)!$. Decode a shuffle starting with the root marked. Send any live vertex touching the marks to $C$ and mark it. Process everything else by greedy deletion in $T$. An early accepted vertex cannot touch the final survivors, and an early rejected one is already gone. Conversely the decoder protects every mark, so every sample works. Expanding the optional factors counts distinct enlargements. This avoids conditioning on an adaptive choice of $S$.

## Limits

The protection rule and rank symmetry matter. Even on a star of degree $d$ the mean is $(1-a+b)^d$. The paper integrates the log bound twice, adding optional vertices between elimination and rank times. I did not audit its tail constants or lower bound.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open as a counting test for surviving bad blocks in a randomized decimation. First exhibit a coupling in which an accepted block really clears its neighbors without biasing surviving priorities. An adjacent pair that must both stay bad kills that coupling. The graph identity alone is group blind.
