---
name: One-cycle probabilities from complementary permanent ratios
does: Replace a weighted permutation cycle event by a reduced determinant with an explicit summable error.
use_when: A dense matching model admits good deletion estimates for a few rows and columns but poor ones for large minors.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex. Derived the error series and checked the uniform permutation case.
source: https://hexagonmath.org/2612.09671v1 §3, determinant argument for one previous row.
found: 2026-12-28
---

## Statement

PROVED in the paper's matching model. CHECKED sufficient hypotheses. Let $W$ be nonnegative doubly stochastic of order $n$, $\operatorname{per}W>0$, $W_{ij}\le B/n$. Sample $\sigma$ with weight $\prod_i W_{i,\sigma(i)}$. For every principal deletion $S$, $k=|S|\ge1$, assume
\[
\left|\frac{\operatorname{per} W[S^c]}{\operatorname{per} W}-1\right|
\le A k^2 e^{Ck}/n .
\]
Use empty permanent one. Then
\[
|n\Pr(\sigma\text{ is one cycle})-\det_{\mathbf1^\perp}(I-W)|
\le (A/n)\sum_{k\ge1} k^3(e^{1+C}B/\sqrt k)^k .
\]

## Why it works

CITED antecedent in the paper is Liu's determinant and permanent identity. CHECKED. For permutation matrix $P$, $-\partial_z\det(I-zP)|_1$ counts $n$ exactly on a single cycle. Average principal minors to get $\det W[S]$ times the displayed permanent ratio. Replacing each ratio by one removes the constant mode by differentiation. Hadamard and $\binom nk\le(en/k)^k$ give the series. For $W=J/n$ with $J$ all ones every minor of order above one vanishes and the singleton ratios equal one, yielding exactly $1/n$.

## Limits

PROVED application. Normalize the remaining regular bipartite graph by its degree, permute symbols using the old row, and delete vertices successively, temporarily inserting a missing edge with probability $\pi$ to get deletion factor $\pi/(1-\pi)$. CITED dense edge estimates supply the precision. I did not check those inputs or the martingale limit. The bound is additive and may be poor near a second invariant component.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Signed spin-network amplitudes fail the nonnegative permutation law test before minor deletion.
- Perfect one-factorization conjecture (2026-12-28) — ARGUED, untested for extending a partial factorization. Check simultaneous cycle constraints first. A single-cycle marginal does not control their intersection.
