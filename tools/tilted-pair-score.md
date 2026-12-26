---
name: Uniform response by conditioning on the sum of two scores
does: Certify a covariance over an entire exponential tilt interval by a conditional mean in one fixed law.
use_when: One binary label selects a wiring and every positive weight varies exponentially with one additive score.
kind: computation-to-proof
field: Exponential families and transfer operators
status: conditional
checked: CHECKED by Codex by conditioning, expanding the derivative coefficients and testing on three finite gauge groups with integer arithmetic.
source: https://hexagonmath.org/pdf/2612.08195v1 §3.5 and §§5.9–5.10 as motivation for doubling only, new derivation and tests in ../work/finite.md
found: 2026-12-26
---

## Statement

CHECKED derivation here. For bounded real \(A,F\) under a probability law, let \(P_t\) have density proportional to \(e^{tA}\). For two independent draws under \(P_0\) put \(S=A_1+A_2\), \(Y=(F_1-F_2)(A_1-A_2)/2\), \(m(S)=E_0[Y\mid S]\). Then
\[
 \partial_t E_tF=\operatorname{Cov}_t(F,A)
 =\frac{E_0[e^{tS}m(S)]}{E_0 e^{tS}},\qquad
 \sup_{t\in\mathbb R}|\partial_t E_tF|\le\|m\|_\infty .
\]
With an external endpoint \(z\), do this conditionally for each \(z\). With fixed endpoint law \(Q\), the length \(\int_I\|\partial_t E_{t,z}F\|_{L^2(Q)}dt\) is at most \(|I|(\int\|m_z\|_\infty^2\,dQ)^{1/2}\), assuming measurable conditional laws.

For binary \(F=\pm1\) and branch masses \(P(x)=\sum p_i x^i,\ N(x)=\sum n_i x^i\), finite nonnegative coefficients with positive total, \(x>0\), the absolute derivative of \((P-N)/(P+N)\) in \(\log x\) is at most
\[
 M=\max_k\frac{|2\sum_{i+j=k}(i-j)p_i n_j|}
 {\sum_{i+j=k}(p_i+n_i)(p_j+n_j)}
\]
over positive denominators. A common monomial multiplier is harmless.

## Why it works

The two-draw likelihood ratio depends only on \(S\), so the conditional expectation \(m\) stays the same throughout the family. Conditional on the total the sign of the covariance can cancel. Take absolute values **after** summing within a total. For polynomials the derivative numerator is \(2x(P'N-PN')\) and its denominator is \((P+N)^2\). Each coefficient ratio is the corresponding conditional expectation, taking \(A\) equal to the exponent. The derivative is a convex combination of these ratios.

CHECKED refinement. On \(x\in[l,r]\), substitute \(x=(l+ru)/(1+u)\), clear a common power of \(1+u\) in numerator and denominator of the derivative already formed, then take coefficient ratios again. Each new coefficient pair is a common nonnegative mixture of old pairs. This can exclude extremes that arise only far outside the interval.

## Limits

A zero denominator coefficient forces a zero numerator in the binary test. Very rare score totals can make the supremum wasteful, especially if the response has a narrowing peak. The bounded-variable identity is elementary. Its use here is to certify a continuous interpolation of a full trace test from finite positive arrays. The spin paper proves different estimates for random currents.

## Tried on

- Yang–Mills (2026-12-26). CHECKED on [finite controls](../work/2026-12-26/b08/finite.md), ARGUED in four dimensions. Apply to [pairing-response](pairing-response.md) at fixed ends with the signed choice and the change of Wilson action. The first sufficient test is \(E_Q\|m_z\|_\infty^2\le4/3002\) on each shape. A large contribution from near-extreme sums rejects this majorant. Continuous scores require conditional densities or measure domination. Replacing them by rounded scores needs a separate error bound.
- Two-dimensional finite gauge models (2026-12-26). CHECKED. The full parameter bound succeeds for \(Q_8\) and an abelian group of the same order, and the endpoint bound rejects \(C_4\) at the tested size. The test alone does not separate commutative and noncommutative groups.
