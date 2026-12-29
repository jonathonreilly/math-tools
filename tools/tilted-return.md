---
name: A two-sided Laplace tilt for oscillating returns
does: Recover a sharp exponential rate for a time-window supremum from upper envelopes and one transform value per tilt.
use_when: The endpoint signal may vanish through oscillation or cancellation between discrete and continuous spectrum.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED by Codex by hand for localization signs and the order of limits.
source: https://doi.org/10.5281/zenodo.25657528 §§3–5, pp. 3–5, eqs. (1)–(3)
found: 2026-12-26
---

## Statement

PROVED in the chain setting, CHECKED general form. Let \(D_L\) be continuous on \([0,\infty)\), \(L\to\infty\), and suppose on an open interval \(J\subset(0,\infty)\) a differentiable real A satisfies, for each fixed \(x\in J\) and all sufficiently large L,
\[
 |D_L(t)|\le C_x e^{xt-LA(x)}\quad(t\ge0),\qquad
 |\widehat D_L(x+i y_x)|\ge c_x e^{-LA(x)},\quad
 \widehat D_L(s)=\int_0^\infty e^{-st}D_L(t)\,dt ,
\]
with positive constants independent of L. Suppose for \(\sigma\) in a left neighborhood of \(\tau>0\) including τ there is \(x_\sigma\in J\) with \(A'(x_\sigma)=\sigma\) attaining the finite continuous maximum value \(I(\sigma)=\max_{x\in J}(A(x)-\sigma x)\). Then
\(L^{-1}\log\sup_{0\le t\le\tau L}|D_L(t)|\to-I(\tau)\).

## Why it works

CHECKED. Fix σ below τ and \(0<d<\min(\sigma,\tau-\sigma)\). Use the envelope at \(x_\sigma+\epsilon\) before \((\sigma-d)L\), and at \(x_\sigma-\epsilon\) after \((\sigma+d)L\). After damping at \(x_\sigma\), each tail costs a constant over ε times \(\exp L[-A(x_\sigma)-\epsilon d+o(\epsilon)]\). Thus the middle must supply at least half the lower bound for the transform. Its absolute integral is ≤ the window maximum times \(e^{-x_\sigma(\sigma-d)L}/x_\sigma\). Take L large, then d to zero, then σ up to τ. The upper bound uses \(x_\tau\) directly.

PROVED example. For alternating positive hoppings \(a<b\) and a tail reversed after L cells, a cell Möbius cross ratio gives a factor \(q^{2L}/(1-rq^{2L})\) with \(q+q^{-1}=(s^2+a^2+b^2)/(ab), |q|<1\). Here \(A(x)=2\min_y(-\log|q(x+iy)|)\), and \(0<\tau<2/a\).

## Limits

No pointwise lower bound at the endpoint. A zero numerator at every minimizing frequency requires a new lower estimate. I did not verify the later multi-bond calibration or uniform Airy expansions.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct gap application. This is a lower test for a return on a growing time window. An envelope inferred from the desired spectral gap itself would make the test circular.
