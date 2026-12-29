---
name: Conditional minors by closing paths
does: Compute all signed endpoint statistics from the partial transition table of a random cycle.
use_when: Pairings are dependent but a determinant tests forbidden cycles.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex by wiring cancellation and the subset inversion including the last edge
source: https://hexagonmath.org/2612.07434v1 §§2–5, cycle exclusion and endpoint minors
found: 2026-12-28
---

## Statement

PROVED. Take a uniform directed cycle on $n$ distinct objects with $n_i>0$ of each color. Reveal $e<n$ edges in uniform random order. Condition on any positive-probability color-count matrix $M$ of the revealed arrows. Set $D=\operatorname{diag}(n_i)$, $L=D-M$, $a=L\mathbf1$, $b=L^T\mathbf1$. Let $Y_{ij}$ count path components ending in color $i$ and starting in $j$, including isolates. For ordered lists $I,J$ of the same length, distinct within each list,
\[
 E[\det Y_{I,J}\mid M]=\det H_{I,J},\qquad
 H=\operatorname{diag}(a)L^{-T}\operatorname{diag}(b).
\]
For any proposed nonnegative integer $M$ within both capacities, independent uniform injections of named tails and heads at each color are acyclic with probability $\det L/\det D$.

## Why it works

Mark a subset of cycles with sign $(-1)^{\#\text{cycles}}$. Where a color recurs, swapping two head-to-tail assignments reverses sign at equal injection probability. The surviving single visits give the determinant. Each forest has $(n-e-1)!$ completions, so the posterior is the injection law conditioned on acyclicity.

Sample one available end and start per paired index. Write $W_{uv}$ for the indicator that start $u$ shares the path of end $v$. Closing pairs in $S$ preserves acyclicity with indicator $\det(1-W_{S,S})$. The ratio of enlarged and original forest probabilities gives its expectation as $\det(1-(L^{-1}_{J,I})_{S,S})$, writing $L^{-1}_{J,I}$ for the submatrix of the inverse. Invert on subsets. Within each determinant monomial the samples are disjoint, giving the factors $a_i b_j$.

## Limits

CHECKED. The coefficient of the full minor in this inversion is $(-1)^{|S|}$ on both sides. Closing every path gives zero for both forest probabilities after enlargement, while the original denominator stays positive. A zero availability gives a zero row or column directly. Unsigned products do not factor. I did not check the three-color distribution.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use seen. A Wilson surface expansion would need equal weights under a rerouting of repeated colors. Test one four-valent Haar integral for unequal contraction weights before trying this.
