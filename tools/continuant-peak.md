---
name: Positive continuant expansion at a distinguished boundary
does: Turns a Catalan series with alternating denominator into symmetric unimodal coefficients and carries the peak across a strip.
use_when: A walk or branching recursion has periodic exceptional rows and only one adjacent weight shift at its last exit.
kind: algebraic
field: Graded representation theory
status: proved
checked: CHECKED by the reader, the series signs, the off-boundary quotient and the sharp shift restriction.
source: https://arxiv.org/pdf/2612.40405 pp. 26, 34–35, 44–46, Prop. 4.7, Thms. 5.8 and 7.4
found: 2026-12-26
---

## Statement

**PROVED** Work formally with \(e\ge3\) integral. Set \(P_0=P_1=1,\ P_j=P_{j-1}-tP_{j-2}\) for \(j\ge2\), \(b=tP_{e-2}\), \(a=P_{e-1}+b\), \(z=q+1+q^{-1}\), \(A=a-zb\). Let \(C(s)=1+sC(s)^2\) have constant term one and set
\[
 B=A^{-1}C(t^e/A^2).
\]
For every \(n,k\ge0\), \([t^n]B^k\) is a nonnegative integral polynomial in \(z\), hence symmetric unimodal in \(q\) with center zero. For \(0\le r\le e-2\),
\[
 [t^n]\frac{P_{e-2-r}B^k+q^{-1}t^{e-1-r}P_r B^{k+1}}{P_{e-1}}
\]
has a peak at \(0\) or \(-1\) and the coefficient at \(-j\) dominates that at \(j\) for \(j\ge0\). In the application this is the graded dimension for rows \((n+ek+r,n)\). At \(r=e-1\) use \(B^{k+1}\) alone.

## Why it works

**PROVED** \(Q_j=P_j/P_{j+1}\) satisfies \(Q_0=1,\ Q_j=(1-tQ_{j-1})^{-1}\). Thus all coefficients are nonnegative, and
\[
 P_{e-2}/a=(1-t(Q_{e-3}-1))^{-1}
\]
has the same property. Telescoping gives \(U=1/a\) and \(V=b/a\) nonnegative. The coefficient of \(z^j\) in \(B\) is
\[
 \sum_{s\ge0} [x^s]C(x)\,\binom{2s+j}{j} t^{es}V^jU^{2s+1}
\]
where the extraction applies only to \(C\). Since \(V(0)=0\), each \(t\)-degree is finite.

**CHECKED** Both off-boundary multipliers \(P_i/P_{e-1}\) are products of the same \(Q_j\). This proves the last-exit positivity directly from the displayed formula. A symmetric unimodal coefficient list is a nonnegative sum of centered interval indicators, by taking successive differences. Convolution of two such indicators counts overlap and decreases away from zero. The shifted sum is therefore increasing up to \(-1\) and decreasing from zero, with the bias given by comparing distances to \(-1\).

## Limits

**CHECKED** A shift by two can fail even for \(1+q^{-2}\). The \(e=2\) parity case needs a different grading. Unimodality gives neither strictness nor decay. I checked the implications from the generating functions, not every Specht branching identity.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — The integer-spin torus character \(q+1+q^{-1}\) supplies the positive basis. Test a blocked strip for the same boundary recursion and exit shifts. A signed coefficient or a second shifted exit defeats this argument. Untested. Even a successful peak theorem permits widths diverging with the cutoff.
