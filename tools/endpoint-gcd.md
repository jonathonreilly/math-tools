---
name: Two endpoint denominators from pairwise gcd charges
does: Bounds how often small reduced denominators can occur despite cancellation in a cumulative sum.
use_when: Consecutive terms are huge but close denominators have small gcd after subtraction.
kind: bound
field: Elementary number theory
status: proved
checked: Codex checked valuation charging, the cubic loss and sharpness for complete pair cancellation.
source: https://github.com/jrusakie/erdos-68/blob/135a28e7f3b603e1f389fa9775034e5291d96d06/denominators.pdf pp. 1–2, Lemma 2 and Theorems 1 and 3
found: 2026-12-26
---

## Statement

**PROVED** For reduced \(c_i/y_i,\ y_i>0\), if the positive integer \(M\) clears their sum then
\[
 \prod_i y_i\mid M\prod_{i<j}\gcd(y_i,y_j)^2.
\]
For \(x_i=i!-1,\ H_n=\sum_{2\le i\le n}1/x_i,\ Q_n=\operatorname{den}(n!H_n)\), integers \(1\le a<b,\ k=b-a\),
\[
 \log(Q_aQ_b)\ge\sum_{a<i\le b}\log x_i-
 \left[\binom k2+(k^3-k)/3\right]\log b .
\]
For denominators of \(H_n\) itself drop \(\binom k2\).

## Why it works

**CHECKED** At each prime choose a denominator of largest valuation \(u\). Isolating that term shows \(u\le v_p(M)+\sum_{\rm others}v_p(y_i)\). Charge the other valuations twice to pairs with this maximum. Two halves summing to one require the square. Now \(Q_aQ_b\) clears \(b!(H_b-H_a)\). Each denominator loses at most \(b!/i!\le b^{b-i}\), since \(i!\) is coprime to \(x_i\). For \(i<j\) the gcd divides \(j!/i!-1<b^{j-i}\). Twice the sum of distances gives the cubic term.

## Limits

The two-endpoint bound permits one small endpoint. **PROVED** With \(k\) of order \(\sqrt b\), Stirling and packing give only \(O_c(\sqrt X)\) indices through \(X\) with \(Q_n\le n^{cn}\) for fixed \(c>0\). I did not replay the source's Lean checks.

## Tried on

- Erdős 68 (2026-12-26) — PROVED obstruction to relying on many small denominators. It leaves an infinite sparse subsequence possible.
- Yang–Mills (2026-12-26) — ARGUED no arithmetic denominator bound applies to the Wilson integrals.
