---
name: Opponent comparison via border tails
does: Excludes reversals in independent waiting-time races by checking suffix sums of reciprocal prefix probabilities.
use_when: Head-to-head wins can cycle but overlap profiles have an ordered difference.
kind: comparison
field: Probability on words
status: proved
checked: CHECKED by Codex, generating-function subtraction, tie convention and summation by parts by hand
source: https://arxiv.org/pdf/2612.33153v1#page=7 (§§2, 5–6, pp. 3, 7–8)
found: 2026-12-22
---

## Statement

PROVED formula, CHECKED tail criterion. On independent iid Bernoulli streams with common $0<p<1$, let $U,V,Z$ be binary targets of length $n$. Set $F(Z,V)=\Pr(T_Z<T_V)-\Pr(T_Z>T_V)$ for first completion times. Let $h_{U,j}$ be the reciprocal probability of the length-$j$ prefix when it is also a suffix, zero otherwise, including $j=n$. Write $\pi$ for the law of $T_U+T_V$ and $f_Z$ for the mass function, extended by zero. Then
$$F(Z,V)-F(Z,U)=\sum_j(h_{V,j}-h_{U,j})G_j,\quad
G_j=\sum_{t\ge2n}\pi(t)[f_Z(t-j)+f_Z(t-j+1)].$$
If every tail sum of the differences is nonnegative, no such tester can reverse that order.

## Why it works

CITED overlap formula for $A_U(z)=E z^{T_U}$ gives $1/A_U=1+(1-z)\sum_j h_{U,j}z^{-j}$. Thus the survival generating function difference is $A_UA_V\sum_j(h_{V,j}-h_{U,j})z^{-j}$. Use survival at the tester time and one tick earlier to count ties neutrally. Deleting the first toss gives $f_Z(s+1)\le f_Z(s)$ for $s\ge n$. Hence $G_j$ is increasing weakly. Summation by parts gives the test.

## Limits

Common entries cancel only in the differences. Shared streams invalidate the convolution. I did not replay the companion census or verify quantitative packing thresholds.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Independent renewal clocks and ordered overlap weights are missing for Wilson transfer histories.
