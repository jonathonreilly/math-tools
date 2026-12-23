---
name: Relative integral rounding at high order
does: Approximates a determinant-one series matrix by an integral one with error controlled after left division by the original.
use_when: The original matrix can be huge but agrees with the identity to high order.
kind: algebraic
field: Symbolic dynamics and normed rings
status: proved
checked: Reader checked the triangular recursion, determinant repair and size independence. Homotopy lifting was not replayed.
source: Series norm https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000181-shift-conjugacy-decidable/tex/signed.tex#L59-L67 | Rounding proposition, steps 1–3 https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000181-shift-conjugacy-decidable/tex/words.tex#L88-L100
found: 2026-12-22
---

## Statement

PROVED · Fix \(n\) and \(0<r<1\). Give real power series the norm \(\sum_k|a_k|r^k\) and matrices the sum of entry norms. For all sufficiently large integers \(l\), every finite-norm \(P\) with \(\det P=1\) and \(P\equiv I\bmod t^l\) admits an integer-coefficient finite-norm \(P'\) with the same determinant and congruence and
\[
\|P^{-1}P'-I\|\le C(n,r)r^l .
\]
The constant is independent of the norm of \(P\).

## Why it works

CHECKED · Construct a right multiplier \(H=I+\sum_{k\ge l}H_k t^k\). At each degree the new coefficient of \(PH\) equals \(H_k\) plus already known terms. Choose entries of \(H_k\) in \([0,1)\) to make it integral. Thus \(\|H-I\|\le n^2r^l/(1-r)\). The determinant \(u=\det H=\det(PH)\) is integral and \(1+O_{n,r}(r^l)\). Once \(\|u-1\|<1/2\), its geometric-series inverse is integral of finite norm with \(\|u^{-1}-1\|\le2\|u-1\|\). Multiply one column of \(PH\) by \(u^{-1}\). Left division by \(P\) cancels the large matrix before estimating the error.

## Limits

CHECKED · The output may be infinite. No coefficientwise sign control or absolute error uniform in \(P\) follows. Rounding \(P\) directly puts \(\|P^{-1}\|\) back into the estimate. In the paper this permits rounding a fine grid in a contraction while keeping neighboring relative increments small.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. The action has neither a high-order integral congruence nor this determinant-one presentation. Enforcing unitarity after rounding would need another estimate.
