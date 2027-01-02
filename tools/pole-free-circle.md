---
name: Recovering tree decay across spurious collision poles
does: Get an integrable tree bound for a regular sum whose individual connected terms are singular.
use_when: A connected graph expansion cancels diagonal poles only after summation.
kind: bound
field: Matrix integrals and cluster estimates
status: proved
checked: Codex checked circle avoidance, the spanning-tree exchange and the scaled largest-gap majorant by hand.
source: https://arxiv.org/pdf/2612.36632v1 Appendix B.1 (B.5) and B.4 (B.27)–(B.31), PDF pp. 84 and 90–92
found: 2026-12-28
---

## Statement

PROVED mechanism, with explicit sufficient hypotheses. Fix \(2\le b\le m\) and \(x_1,\ldots,x_b\in\mathbb R\). Suppose a finite sum \(F(w)\) is holomorphic on a neighbourhood of \(|w|\le1/(4m)\). Off individual poles it is a sum over connected multigraphs on these labels of bounded coefficients times one factor per edge \(ij\),
\[
 [(i_{\rm c}(x_i-x_j)+(i-j)w+k)(i_{\rm c}(x_i-x_j)+(i-j)w+k')]^{-1},
\]
where \(i_{\rm c}=\sqrt{-1}\), \(i\ne j\), and shifts \(k,k'\) are integers. Assume fixed bounds in terms of \(m\) for the coefficients on this disk, number of terms and edge counts. Then
\[
 |F(0)|\le C_m \sum_{\text{trees }T}\prod_{ij\in T}(1+(x_i-x_j)^2)^{-1}
 \le C'_m\prod_{j<b}(1+g_j^2)^{-1}
\]
with \(g_j\) successive gaps after sorting.

## Why it works

CHECKED choose \(R\in[1/(8m),1/(4m)]\) avoiding each \(|x_i-x_j|/|i-j|\) by at least \(1/(16m^3)\). Total forbidden length is below the interval length. On \(|w|=R\) every zero-shift denominator is bounded away from zero by reverse triangle inequality, and every nonzero shift has real part of magnitude at least \(3/4\). Both grow at least linearly at large separation. Drop all but tree edges at fixed cost and apply Cauchy to the **whole sum**. Insert each missing adjacent edge, deleting a no-shorter edge crossing the same cut on the new cycle. Already inserted adjacent edges survive.

For a difference with multiplier bounded by \(C_m\min(1,ad^2)\), separate at a largest gap \(g_*\), with \(g_*\le d\le(b-1)g_*\), \(d=g_*+\) a function of the other gaps. On rescaling \(y=\sqrt a\,d\), the integral divided by \(\sqrt a\) has majorant \(C'_m\min(1,y^2)y^{-2}\prod_{j\ne *}(1+g_j^2)^{-1}\) in the new variables. This is integrable.

## Limits

Actual poles of the sum inside the disk invalidate the argument. The source uses a separate pole classification and a logarithm to enforce connectedness. I did not verify the whole contour representation. Constants can grow badly with graph size.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test on a fixed number of holonomies before taking absolute values in a character expansion. For spin parameter \(n\), the character \(\sin(nz)/\sin z\) grows exponentially along a fixed imaginary shift. A termwise fixed-radius estimate therefore fails at unbounded spin. Only a resummed holomorphic estimate could justify this route.
