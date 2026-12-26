---
name: Centered insertions into a matching expansion
does: Control a finite Wick expansion with a singular inserted kernel uniformly in particle count.
use_when: A generator is too singular to square but its time integral is small in a product norm.
kind: bound
field: Mean-field dynamics and probability
status: proved
checked: CHECKED by Codex by counting supports and deriving the mixed-norm endpoint estimates.
source: https://arxiv.org/pdf/2612.40996v1 — §3, Proposition 3.1 proof, steps 2–4, (3.2), (3.9), (3.12)–(3.14)
found: 2026-12-26
---

## Statement

PROVED. Let $z_1,\ldots,z_N$ be independent with common law $f$. Let $S$ be symmetric, centered in each argument under $f$, with $\|S\|_2\le s<1/2$. For $I\subset[N]$ sum over matchings on subsets of $I$, including the empty one,
$$M_I=\sum_D(-2/N)^{|D|}\prod_{\{a,b\}\in D} S(z_a,z_b).$$
For fixed $j$ sum $h(z_{i_1},\ldots,z_{i_j}) M_{[N]\setminus\{i_1,\ldots,i_j\}}$ over ordered distinct indices to get $C_j(h)$. Suppose $h$ is centered separately in its last $\ell$ arguments. For $1\le p_1\le\cdots\le p_\ell\le2$ put $\sigma=\sum 1/p_i$. Then
$$\|C_j(h)\|_1\le C(j,s) N^{j-\ell+\sigma}\|h\|_{L^1(f^{j-\ell};L^{p_1}\cdots L^{p_\ell})},$$
with the last variable innermost. For fixed $h$ with finite displayed norm and $\sigma>\ell/2$ this is little-oh of the displayed power. The integrated version holds with an integrable norm and uniform $s$.

## Why it works

CHECKED. If all variables are centered, terms with unequal supports are orthogonal by integrating one unused coordinate. With $r$ pairs there are at most $N^{2r+j}/(2r+j)!$ supports. The ordered expansion has coefficient $1/(N^r r!)$ in absolute value and at most $(2r+j)!$ terms per support. Thus $\|C_j(h)\|_2^2\le N^j\|h\|_2^2\sum_{r\ge0}(2r+j)!s^{2r}/(r!)^2$. For $j=0,h=1$ this series is $(1-4s^2)^{-1/2}$.

Fix all but the last $k$ centered coordinates and pay $N^{j-k}$ by summation, then $N^{k/2}$ by the preceding estimate. Interpolate these endpoints after projecting onto centered functions by products of $I-E_i$ (norm at most $2^\ell$). Approximate by bounded re-centered kernels for the strict little-oh improvement.

## Limits

Keep the denominator $N$ even after deleting labels. Matching weights need not be positive. Uniformity fails in this proof near $s=1/2$. The transport regularity estimates for singular forces and the announced extensions were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open for an error term in a block expansion. Integrate a pair defect along a proposed flow before estimating its norm, then test separate centering, independence of the reference blocks and the $1/N$ scaling. A nearest-neighbor Wilson coupling with order-one edge weights fails the last test. No such renormalized representation has been established.
