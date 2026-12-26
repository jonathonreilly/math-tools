---
name: One-sided truncation of a geometric mean by moments
does: Upper-bound an exponential of an averaged logarithm from any finite prefix of ordinary moments.
use_when: A product average is expensive but low moments of the missing mass are tractable.
kind: bound
field: Moment inequalities
status: proved
checked: CHECKED by hand and in Lean for the rational coefficient recurrence given the moment-ratio inequalities. Also checked a two-point law.
source: https://arxiv.org/pdf/2612.40351v1 §4.2, Lemma 4.2 and (4.4), pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED** inside Lemma 4.2. Let $0\le X\le z<1$ almost surely under a probability law, $m_j=\mathbb E X^j$ and $m_0=1$. Define
\[
d_k=\frac{m_k-\sum_{i=1}^{k-1}d_i m_{k-i}}{k}\qquad(k\ge1).
\]
All $d_k\ge0$, and for any $l\ge1$,
\[
\exp\mathbb E\log(1-X)\le1-\sum_{k=1}^l d_k.
\]
**CHECKED** the omitted positive sum is at most $z^{l+1}/((l+1)(1-z))$ since $d_k\le m_k/k$.

## Why it works

**CHECKED.** Expand $G(t)=\exp\mathbb E\log(1-tX)=1-\sum_{k\ge1}d_kt^k$ for $|t|<1/z$. Logarithmic differentiation gives the recursion. If $X$ is not identically zero, Cauchy–Schwarz makes successive moment ratios nondecreasing. Given previous nonnegative coefficients, for $k\ge2$,
\[
\sum_{i<k,\ i\ge1}d_i m_{k-i}\le
\frac{m_k}{m_{k-1}}\big(m_{k-1}-(k-2)d_{k-1}\big)\le m_k .
\]
Use $m_0=1$ for the last summand. The first correction beyond Jensen is $\operatorname{Var}(X)/2$. For equiprobable $0,x$, the left side is $\sqrt{1-x}$, bounded by $1-x/2-x^2/8$ by squaring. The paper uses three coefficients after random deletion of row mass. I did not check every subsequent scalar optimization.

## Limits

Sign-changing $X$ need not have this coefficient sign. The tail bound loses uniformity as $z$ tends to one. The upper truncation by itself extends to $0\le X\le1$ by applying it to $rX$ and taking $r\uparrow1$ with monotone convergence.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** Test a normalized positive conditional overlap $1-X$ before summing logs. An upper bound on the geometric mean gives the wrong direction for an upper bound on its negative logarithm. A lower estimate from the tail would need a uniform $z<1$ or replacement moment decay. No such bound found.
