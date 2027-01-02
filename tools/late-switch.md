---
name: An invisible perturbative change of the long-time limit
does: Preserve any finite jet of a memory equation while changing the large-time intermediate map.
use_when: Fixed-time matching is being extrapolated to a coupling-dependent time scale.
kind: counterexample
field: Asymptotic analysis
status: proved
checked: CHECKED by hand, order count and nonuniformity on moving times
source: https://arxiv.org/pdf/2612.35782v1 Appendix B, B1–B5, PDF p. 6 and supplement S65–72
found: 2026-12-26
---

## Statement

PROVED ([Appendix B](https://arxiv.org/pdf/2612.35782v1#page=6), finite-order mechanism). Fix integer \(k\ge2\), \(c>0\), finite matrices and \(\lambda\) real. In an intermediate propagator \(G_\lambda(t)\) replace it by
\[
 G_\lambda(t)+A(1-e^{-c\lambda^2 t})^k .
\]
For fixed \(t\) the perturbation starts at order \(2k\). If the stationary convolution kernel is linear in that propagator with a prefactor \(\lambda^2\) and remaining coefficients regular in \(\lambda\) and locally integrable in time order by order, its formal series, the solution with identity initial condition and its time-local log derivative agree through order \(2k\) for the same free matrix generator. For fixed \(\lambda\ne0\) the change of intermediate map tends to \(A\).

## Why it works

CHECKED. The switch starts with \((c\lambda^2t)^k\). Formal convolution is triangular in the coefficients and the zeroth solution is an invertible exponential. At \(t=b/\lambda^2\) the multiplier is already \((1-e^{-cb})^k\). In the paper \(A\) is proportional to the difference of two trace-preserving population limits, so it has trace-zero output.

## Limits

A different intermediate limit need not survive projection to an observable. The spin-boson tail analysis needs additional resolvent and bath assumptions. I did not verify them. The switch alone guarantees neither positivity of a modified dynamics nor realization by a microscopic Hamiltonian.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED as a falsifier of fixed-order reasoning. For \(D\lambda^2\to\infty\), the same scalar multiplier at \(t=D\) tends to one despite vanishing through any preassigned finite lower order. ARGUED require a uniform remainder on the actual box sequence. This is no counterexample to the Wilson theory. It works equally for abelian data.
