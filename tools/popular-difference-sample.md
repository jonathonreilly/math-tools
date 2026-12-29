---
name: Small samples retaining popular differences
does: Replace a large structured configuration by a short witness whose additive relations still control the large set.
use_when: Many sets have small difference support and summing the costs of all their full descriptions is wasteful.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by rebuilding the matching estimate and counting terms after substitution.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/cyclic.pdf §3.1, Lemma 4, pp. 5–6
found: 2026-12-28
---

## Statement

PROVED. For sufficiently large $k$ let $A$ be a $k$-set in an odd prime cyclic group with at most $k(\log_2 k)^2$ nonzero differences counted up to sign. There are $X\subset Y\subset A$, $|Y|=k-O(k^{0.85}(\log k)^2)$, $|X|\le2k^{0.9}$, and a graph $E$ on $Y$ with maximum missing degree at most $k^{0.95}$ such that $X$ realizes every difference class of $E$ and every vertex has a neighbor in $X$ in $E$. Any real function on $X$ preserving all equalities of two six-term sums in the group (repetition allowed) extends linearly in the function values to $Y$, preserving equal differences there.

## Why it works

Delete a vertex whenever it meets at least $k^{0.95}$ edges of classes currently smaller than $k^{0.8}$. Each class pays at most $k^{0.8}$ deleted incidences in that charging scheme. Keep the popular edges. Sample remaining vertices independently with probability $k^{-0.1}$. CHECKED a class has maximum degree two, hence a matching of size at least one third its edge count by greedy deletion. Missing it costs at most $\exp(-k^{0.6}/3)$. A union bound over classes and all neighborhood misses plus Markov on sample size suffices.
 
For $y$ use a sampled neighbor and a sampled pair of the same oriented difference to express $y=x_1-x_2+x_3$. Extend by this formula. Equality of representations requires three terms per side after rearranging, and equality of two differences requires six. Pad with repeated equal terms. Restriction recovers the original function, so the dimension is retained.

## Limits

The sample controls only popular classes. Use its support as a smaller forbidden event, not as an exact description of all original supports. I did not audit the complete enumeration of exceptional tuples.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no immediate use. A common difference class has a bounded-degree matching here, unlike a common output representation in tensor products.
- Random cyclic clique thresholds (2026-12-28) — PROVED combined with [projection stability](difference-projection-stability.md) to pay for the low-dimensional exceptional family.
