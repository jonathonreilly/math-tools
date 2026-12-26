---
name: Bounding distinct values by independent projected histograms
does: Certifies a worst-cell support bound using products of small marginal counts even with repeated values.
use_when: Distinct values are hidden by multiplicities and only low-dimensional projections are cheap.
kind: counting
field: Combinatorial algorithms
status: proved
checked: CHECKED by Codex by counting independent ordered choices and examining a subspace obstruction.
source: https://hexagonmath.org/2612.08197v1, Section Bounding the number of distinct sums, Distinct values lemma
found: 2026-12-26
---

## Statement

PROVED. A cell contains a multiset of $b$ vectors in $\mathbb F_p^D$ for prime $p$, with $s$ distinct values. Fix $1\le K\le D$. Use all $\mathcal T$ obtained by restricting to $K$ coordinates in increasing order then applying any invertible $K$-square linear map. Let $H_i(T)$ count occurrences mapping to the $i$th unit vector. For $\mu>0$ set $\Phi=|\mathcal T|^{-1}\sum_T\prod_{i=1}^K(1+H_i(T)/\mu)$. Then
\[
(s-p^{K-1})_+^K\ \le W:=\sum_T\prod_i H_i(T)
\le |\mathcal T|\mu^K\Phi,\qquad \Phi\le(1+b/\mu)^K.
\]
For multiple cells $s_{\max}\le p^{K-1}+(\sum_c W_c)^{1/K}$.

## Why it works

CHECKED. Keep one occurrence of each distinct value and choose an ordered independent tuple. After $j$ choices at most $p^j$ values are unavailable, giving even the product lower bound $\prod_{j=0}^{K-1}(s-p^j)_+$. A nonsingular coordinate minor and its inverse send the tuple to the prescribed unit vectors. Restore multiplicities, which can only increase the count. The upper bound is the fully occupied term of the positive expansion.

## Limits

All $p^{K-1}$ elements of one subspace of dimension $K-1$ give zero product for every test. This explains the unavoidable additive allowance. There are $\binom{D}{K}|\mathrm{GL}_K(\mathbb F_p)|$ maps. A bound on support alone leaves signed sums uncontrolled. I did not verify the full indexing exponents.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A bound on distinct discretized labels does not control multiplicities in a transfer trace. It already misses an entire subspace of labels.
