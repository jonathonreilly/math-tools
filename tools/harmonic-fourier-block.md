---
name: Fourier damping from one block of reciprocal weights
does: Control lattice effects in a first normal correction using a single active block of nonidentical weights.
use_when: Independent indicators have varying probabilities, and ordinary smoothing stops at the size of the correction.
kind: bound
field: Probability
status: proved
checked: CHECKED by Codex · rederived the integral lower bound, smoothing range and inversion sign
source: https://hexagonmath.org/2612.09615v1 · §§4–5, transform estimate and threshold inversion
found: 2026-12-29
---

## Statement

PROVED (block argument isolated). Let \(A\to\infty\), with independent Bernoulli variables of parameters \(p_i\) for all integer \(A\le i\le2A\), \(p_i(1-p_i)\ge c_0>0\). Add an independent real variable to \(\sum B_i/i\). If the resulting variance satisfies \(c_1/A\le V\le c_2/A\) for fixed positive constants, its centered, variance-one characteristic function obeys
\[
 |\psi(t)|\le e^{-c\min(t^2,A)}\qquad (|t|\le A)
\]
for all sufficiently large \(A\), with \(c>0\) depending only on these constants.

## Why it works

CHECKED. Put \(w=|t|/(2A\sqrt V)\). Each squared factor is \(1-4p_i(1-p_i)\sin^2(wA/i)\). For \(w\le1\) the sum of sines squared controls \(Aw^2\). Otherwise the sum divided by \(A\) differs from \(\int_1^2\sin^2(w/y)\,dy\) by \(O((1+w)/A)=O(A^{-1/2})\). The integral is positive, continuous and tends to \(1/2\) by integration by parts after \(y\mapsto1/y\). Thus smoothing can reach \(T=A\). Inverting a strictly exceeded threshold takes the complement of the weak lower event and reverses the sign of its skewness correction.

## Limits

An Edgeworth expansion also needs low-frequency moment control. A block of identical weights can resonate. I did not audit the coupon moment tails or the authors’ formalization.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use. Conditional independence of links on a sparse set does not supply these frequencies or a bound on the low spectrum.
