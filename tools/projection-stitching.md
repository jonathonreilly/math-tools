---
name: Stabilizing approximate projections with unrelated kernels
does: Produces a rank-convergent idempotent by retaining the new image constraint while suppressing changes to the old projection.
use_when: Successive approximate retractions agree on their target up to small rank but may differ by full rank off it.
kind: algebraic
field: Arithmetic geometry and operator theory
status: proved
checked: CHECKED by hand here via two noncommutative factorizations and summable rank errors. Integral descent is a separate argument.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L28257-L28348 (§50, descent of approximate projections)
found: 2026-12-27
---

## Statement

**PROVED algebra in §50. CHECKED version over a rank metric.** In a complete unital ring with rank \(r\) satisfying the triangle inequality, \(r(AB)\le\min(r(A),r(B))\), \(r(-A)=r(A)\), and \(r(A)=0\) only for zero, take \(P_i,\ i\ge1\). Suppose
\[
 r((P_j-1)P_i)\le \epsilon_i+\epsilon_j\quad (|i-j|\le1),
 \qquad \epsilon_i\ge0,\quad\sum_i\epsilon_i<\infty .
\]
Starting from \(Q_0=0\), put \(Q_i=P_iQ_{i-1}+P_i(1-Q_{i-1})P_i\). Then \(Q_i\) tends in rank to an idempotent \(Q\), with
\[
 r(Q_{i+1}-Q_i)\le2(\epsilon_i+\epsilon_{i+1}),\qquad
 r(Q_i^2-Q_i)\le2\epsilon_i .
\]

## Why it works

**CHECKED.** \(Q_i=P_iH_i\) and \(Q_i-1=(1+P_i(1-Q_{i-1}))(P_i-1)\). Thus \((Q_i-1)Q_i\) factors through \((P_i-1)P_i\). Also
\[
 Q_{i+1}-Q_i=(P_{i+1}-1)Q_i-P_{i+1}(Q_i-1)P_{i+1}.
\]
Each term contains one of the two ordered cross errors. Submultiplicativity proves the estimates, and multiplication is continuous for this metric. For exact projections with the same image the update returns the old projection once it is initialized.

**PROVED in II.** For rational approximants the paper clears a product of squared denominators, estimates these two factorizations at common finite precisions, and uses a rank comparison before taking the limit. Recovering a particular integral image requires saturation, with precision increased by the valuation of the denominator. **CITED** I supplies the surrounding section machinery. The ring argument has no companion dependency.

## Limits

Small individual idempotence errors alone say nothing about the cross errors. In operator norm the outer factors may be large. Even exact rank convergence grants no uniform inverse or log determinant bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27).** No direct gap application. A sequence of coarse projections might be made compatible in normalized rank, but a single soft mode has vanishing rank fraction and can still destroy the gap. Check a diagonal family with one energy \(1/R\) before relying on any such projection. Failed as a spectral criterion.
