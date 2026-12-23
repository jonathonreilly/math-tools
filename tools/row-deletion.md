---
name: Gaussian moment comparison by deleting an exchangeable row
does: Recover fixed moments of many column overlaps with parity-sensitive errors.
use_when: Appending a constrained row changes the distribution of the prefix by its extension count.
kind: comparison
field: Asymptotic enumeration
status: proved
checked: CHECKED the exact deletion identity and leading Gaussian cancellation, not the analytic estimates
source: https://hexagonmath.org/2612.05821v1 §§8–9 pp. 17–21, Lemmas 13–14, (30)–(34)
found: 2026-12-22
---

## Statement

PROVED. Fix $0<\delta<1$ and degree $f$. For $4\mid N$ sufficiently large and $0\le k\le N^{1-\delta}$, sample a uniform labelled $k\times N$ sign array with orthogonal rows. Set $X_{ab}=N^{-1/2}\sum_i x_{ia}x_{ib}$ for unordered pairs $a\ne b$, $p=k/N$. For each degree-$f$ monomial $F$ (repetitions allowed), compare with independent centered Gaussians $G_{ab}$ of variance $p(1-p)$. Uniformly,
$$|EF(X)-EF(G)|=O_{f,\delta}((\log N)^C N^{-b_f}),\qquad b_f=1\text{ for even }f,\quad b_f=1/2\text{ for odd }f,$$
with finite $C=C(f,\delta)$.

## Why it works

For $k,f>0$ write the ordered list of pairs as $e_i$. On a uniform height $k-1$ array let $W_S$ sum $\prod_{a\in S}x_a$ over legal last rows, and let $X'$ use the shorter height. By row symmetry replace the first factor by $k x_a x_b/\sqrt N$ in expectation. Expanding the rest gives exactly
$$\frac{p}{E W_\emptyset}\sum_{I\ni1} N^{1-|I|/2} E[F_{I^c}(X')W_{\partial I}],$$
where $\partial I$ consists of odd endpoints. The paper expands marked extension sums by Fourier inversion. After Gaussian comparison only a single mark pair or a repeated edge survives at leading order. With $u=1-p$ the update is $p[-EF(G)/u+\sum_{j>1:e_j=e_1}EF_{\{1,j\}^c}(G)]$. Wick contraction gives $EF(G)$ exactly. The outside $p$ buys a factor $N^{-\delta}$ per round of error improvement.

## Limits

The unweighted prefix is generally biased after extension. Dividing inside the expectation is wrong. The Fourier tail, exceptional prefixes and growing-order estimates require separate work. I have not verified them or the logarithmic regime of Thm 15.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested as a comparison for many weak observables. Literal slice deletion fails because Wilson slices have neighbours and lack row exchangeability. The immediate target is the endpoint counting exponent for partial Hadamard matrices.
