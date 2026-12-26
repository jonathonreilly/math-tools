---
name: Centering a recurrence at the current ratio
does: Turn a nearly two-term denominator into a relative bound for exponentially small first differences.
use_when: A dominant positive pole hides a smaller oscillating pole in a sequence of coefficients.
kind: bound
field: Enumerative combinatorics
status: proved
checked: CHECKED the centered identity and weighted remainder by hand. Polynomial fit and formal proof not replayed.
source: https://hexagonmath.org/2612.08126v1 §§2–5, especially §3 on the ratios
found: 2026-12-26
---

## Statement

PROVED in §3 for descent avoidance. CHECKED general one-step form. Let \(f_0,\ldots,f_{n+1}>0,\ s_0=0,\ s_i=f_{i-1}/f_i,\ d_i=s_i-s_{i-1}\). Suppose \(d_n\ne0,\ g_0=1\), and \(\sum_{j=0}^m g_jf_{m-j}=0\) for \(m=n,n+1\). If
\[
 s_i\le R\ (1\le i\le n+1),\qquad
 |s_m-s_n|\le C A^{n-m}|d_n|\ (0\le m\le n),\qquad A>0,
\]
then
\[
 \left|d_{n+1}/d_n-g_2s_ns_{n+1}\right|
 \le (C/A)\sum_{j=3}^{n+1}|g_j|(RA)^j .
\]
If the interval lies in \([-u,-l]\) with \(0<l\le u<1,\ A\ge1,\ CA\ge1,\ CA(A-1/l)\ge1\), the history bound propagates.

## Why it works

Subtract \(s_n\) times the later recurrence from the earlier one using \(f_i s_i=f_{i-1}\) and \(f_{-1}=0\). The first lag vanishes. Divide by \(f_{n+1}d_n\) and bound the rest by products of ratios. For \(m<n\), the next history cost relative to \(|d_{n+1}|\) is at most \(1+CA^{n-m}/l\), within the new allowance.

PROVED in the paper. For the probability \(f_n\) of avoiding consecutive decreasing triples, the reciprocal generating function has coefficients \(1,-1,0\) periodically divided by factorials. Multiply it by a degree-14 polynomial to isolate two lags. At \(R=17/14,A=5/2,C=11/10\) a weighted tail of at most \(0.05653\) costs less than \(0.0249\). Normalize the two-sided marked triple sum by \(f_p f_q d_p\) before estimating its small terms.

## Limits

Initialize history and bound the new ratio separately. A fitted denominator without a weighted residual certificate is insufficient. The paper’s quotient refinement has an exception at \(i=2,n=7\).

## Tried on

- Yang–Mills (2026-12-26) · CHECKED failure for the alternating version. For \(f_n=\mathrm{Tr}\,T^n\) with positive transfer spectrum and finite consecutive traces, Cauchy–Schwarz gives \(f_n^2\le f_{n-1}f_{n+1}\). Thus the ratio differences cannot alternate. A same-sign variant would still need a uniform weighted residual.
