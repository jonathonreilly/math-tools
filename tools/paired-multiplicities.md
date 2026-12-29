---
name: First moments at traversal multiplicity levels
does: Excludes almost completely matched path patterns without treating repeated edges as fresh random choices.
use_when: Word collisions are exponentially cheap in squared weight but the same edge may be reused many times.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex · Recomputed the incidence budget and both signs of the entropy inequality.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-with-Zero-Divisors-September-23-2026/paper.pdf §3, bounded-pattern estimate. Also https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Group-Algebra-That-Is-Not-Directly-Finite-October-4-2026/direct-finiteness.pdf §4, common grid and stage expectations
found: 2026-12-27
---

## Statement

PROVED · The following isolates the numerical implication of the two proofs. Let $L\to\infty$, $L\le H\le CL$ for fixed $C$. A pattern of total length $H$ consists of nonbacktracking walks on a loopless graph, cyclically nonbacktracking and closed except possibly one rooted interval. Give each used edge its traversal count $m_e\le M$ for fixed $M$. At level $j=1,\ldots,\max m_e$ retain edges with $m_e\ge j$ and their endpoints, numbering $E_j,V_j$. Set $k_1$ to the number of exceptional intervals, $k_j=0$ later.

Use blocks $i$ of scale $s$ with common edge multiplicity $m_i$ within a block, grouped into comparison components $U$. Write $S_U=\sum_U m_i$, $z_U=\max_U m_i$, and $b_U$ for unmatched block occurrences. Suppose $s\sum S_U=H+o(L)$, $s\sum b_U\le b+o(L)$, $b\le\varepsilon H$. Each component either has a self-comparison or satisfies $2z_U\le S_U+b_U$. Let $\delta s/2\le d_i\le a_0s$ with fixed $\delta,a_0>0$. Suppose realization implies at least one witness at **every** level, whose expected count is bounded by
\[
 n^{V_j-E_j-k_j}\exp\left(o(L)-\sum_{m_i\ge j}d_i+
 \sum_{\substack{U:\ z_U\ge j\\\text{no self-comparison}}}
 (2\min_{i\in U}d_i-\delta s)\right)
\]
for $n\ge1$, uniformly. For $\varepsilon\le\min(1/4,\delta/[16(1+a_0)])$ the realization probability is at most $\exp(-\delta H/(4M))$ for large $L$. A union over $\exp(o(L))$ such patterns still tends to zero.

## Why it works

CHECKED · At a vertex the largest incident multiplicity is at most half the total plus half the endpoint count, since each turn uses different half-edges. Thus $\sum V_j\le H+k_1$ and $\sum E_j=H$. Multiply **bounds**, then choose the smallest. A component without a self-comparison costs at most $(2z-S)d_{\min}-\delta sz$. For $2z\le S$ use the lower bin bound, otherwise use the upper bound and $2z-S\le b_U$. Either way the cost is at most $a_0sb_U-\delta sS/2$. Self-comparisons already pay the negative term. Summation and Markov give the claim with no independence.

PROVED · To obtain the hypothesis, bin reduced words by $d=\lfloor-\log P(W)\rfloor$. If $\sum_{|W|=s+O(1)}P(W)^2\le e^{-2\delta s+O(1)}$, a bin has at most $e^{2d-\delta s}$ choices for large $s$. Count full string assignments and then project to active blocks, allowing the cheapest block to be inactive. A tree of near-full comparisons copies its word at subexponential cost. A nonzero shift inside one block forces periodicity. A long inverse reflection would invert a central letter or cancel a central pair.

For boundedly many offsets $a$ in comparisons $x\mapsto\pm x+a$, say $d$ offsets, put $N=\lfloor L^{1/(2d+2)}\rfloor$, $R=\lfloor\sqrt N\rfloor$. Pigeonhole the fractional vectors of $ua/L$ to get $1\le u\le N^d$ within $1/N$ of integers. Grid size $s=L/(uR)$ tends to infinity, is $o(L)$, and aligns all offsets within $R/N$ of a grid step in relative units.

## Limits

The level bound is a real hypothesis. The papers get it by switching in conditioned matchings, counting injective embeddings of the image graph and requiring distinct underlying edges in comparisons. I did not verify the complete random model. Unbounded multiplicity or linearly many offsets can destroy the saving.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, open only for a blocked representation. Test the sum of squared turn weights with multiplicities on a physical block, then the largest traversal count. The [two-replica test](../work/wilson-swap.md) rules out the bare character weights and clipping before integration. A physical-block estimate still requires actual Wilson witnesses and first moments.
