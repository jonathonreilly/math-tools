---
name: A moment ratio test for positive falling factorials
does: Forces positive coefficients after a logarithmic substitution using only successive moment ratios.
use_when: An exponential generating function has positive rapidly growing coefficients but substitution creates alternating Stirling sums.
kind: bound
field: Formal series and knot invariants
status: proved
checked: CHECKED by Codex the deletion injection and strictness even at the ratio threshold.
source: https://arxiv.org/pdf/2612.41011v1 §5.1 Lemma 5.1, pp. 10–11
found: 2026-12-26
---

## Statement

**PROVED.** Let $D_0=1$, $\lambda\ge0$, $\delta=\lambda-\lfloor\lambda\rfloor$, and $D_j$ real with
$$D_j\ge S_jD_{j-1},\qquad S_j=j(j+1)/2-j\delta,\quad j\ge1.$$
Then every coefficient, including the constant, of
$$(1+X)^\lambda\sum_{j\ge0}D_j\frac{\log(1+X)^j}{j!}$$
is strictly positive as a formal series. A test through $j=n$ suffices through degree $n$.

## Why it works

Define $L(Y^j)=D_j$. Remove the nonnegative integer power of $1+X$ and apply $L$ to $(1+X)^{Y+\delta}$. Multiply coefficient $m+1$ by $(m+1)!$ to obtain the alternating sum with sign $(-1)^{m-j}$ and magnitude $b_{m,j}E_j$, where $E_j=D_{j+1}+\delta D_j$ and $b_{m,j}=[Y^j]\prod_{i=1}^m(Y+i-\delta)$.

**CHECKED.** A subset of size $m-j+1$ contains an index at most $j$. Delete its least index and record it, an injection giving $b_{m,j-1}\le S_j b_{m,j}$. Since $S_{j+1}>S_j$ and $D_j>0$, $E_j>S_j E_{j-1}$ for $j\ge1$. Pair from the highest degree, leaving a positive term if necessary. Degree one uses $E_0>0$.

## Limits

Sufficient only. The requirement accumulates roughly two factorials. No representing measure is required. I checked this criterion separately from the estimates verifying it for particular knots.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Failed as a general positive-spectrum argument. A single excited energy gives geometric moments, which violate the quadratic ratio test eventually.
