---
name: Cauchy determinant lower bound for multiplicative rank
does: Force a large prime-valuation rank from coverage of distinct pair sums by products.
use_when: A small set of denominators clears a whole positive Cauchy matrix.
kind: bound
field: Additive combinatorics
status: proved
checked: Codex counted all cross terms and derived the explicit log constant
source: https://hexagonmath.org/2612.05895v1 appendix A, reduction to a size estimate, determinant lemma
found: 2026-12-22
---

## Statement

PROVED. Let $U,B$ be finite sets of positive integers, $|U|\ge4$, $B\subset[1,X]$. Suppose $u+v\in BB$ whenever $u,v\in U$ are distinct. Let $D=\mathrm{lcm}(B)$, $k=\lfloor |U|/2\rfloor$ and $r$ the rational rank of the prime-exponent vectors of $B$. Then
\[
 (k-1)\log(2)/4\le\log D\le r\log X .
\]

## Why it works

CHECKED. Choose $x_1<\dots<x_k<y_1<\dots<y_k$ in $U$. Each entry $D^2/(x_i+y_j)$ is integral. Its Cauchy determinant is nonzero. In the product formula pair $(x_j-x_i)/(x_j+y_i)\le1/2$ with $(y_j-y_i)/(x_i+y_j)<1$ for $i<j$. Discard diagonal denominator factors to get $1\le D^{2k}2^{-k(k-1)/2}$. For the upper bound select a maximum absolute nonzero $r$-minor in the valuation matrix. Every column expands in the selected columns with coefficients of magnitude at most one by Cramer's rule on the selected rows. Nonnegativity bounds every prime exponent by the sum in those columns, so their product is divisible by $D$.

## Limits

Rank zero is impossible under the hypothesis. The estimate loses $\log X$ in converting to rank and requires every cross sum. No verification of the paper's far stronger growth step is implicit.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct use. The determinant has an arithmetic integrality floor absent for arbitrary real transfer entries.
