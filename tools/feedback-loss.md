---
name: Protecting a quadratic prediction loss by a probe field
does: Bounds the drift of a chosen field by variances on the actual time-averaged quantum state.
use_when: Many incompatible measurements disturb a state and one can set a common driving field.
kind: bound
field: Quantum information
status: proved
checked: Codex checked the centered frame, triangular integration and feedback coefficient
source: https://hexagonmath.org/2612.05862v1 §2 and Appendix A.1–A.2, Lemma A.2 (17–18)
found: 2026-12-22
---

## Statement

PROVED · For finite-dimensional data in state \(\omega\), Hermitian \(R_i\) with \(\|R_i\|\le1/2\), \(u>0\) and fixed Hermitian \(F\), evolve with
\(H=I\otimes F+u\sum_i Z_i\otimes R_i\) for probes initially in the \(+1\) eigenstates of Pauli \(X_i\). Let \(\sigma\) be the reduced data state averaged uniformly over \(0\le t\le1\). Then
\[
 |\mathrm{tr}((\sigma-\omega)F)|\le u^2\sum_i\mathrm{Var}_\sigma(R_i).
\]
For \(F=-16u^2\sum_i(R_i-c_i I)^2\) with real predictions \(c_i\), this controls the change in the expectation of the sum of squared losses by \(1/16\) of the variance sum. That expectation in state \(\tau\) equals \(\sum_i\mathrm{Var}_\tau(R_i)+\|m_\tau-c\|_2^2\), \(m_{\tau,i}=\mathrm{tr}(\tau R_i)\).

## Why it works

CHECKED · Replace the coupled operators by \(A_i=R_i-m_{\sigma,i}I\) while keeping \(F\) fixed. The extra probe rotations commute and disappear on partial trace. Energy conservation expresses the field change as \(-u\sum_i\langle Z_i A_i(t)\rangle\). On the initial vector \(Z_i\psi=iY_i\psi\), and \(Y_i(t)\) commutes with \(A_i(t)\). Integrate \(\dot Y_i=2uX_i A_i\) backward in this expectation. Cauchy–Schwarz gives magnitude at most \(2u^2 a(t)\int_0^t a(s)\,ds\), \(a^2=\sum_i\langle A_i(t)^2\rangle\). Time integration yields \(u^2(\int a)^2\le u^2\int a^2\). Tracing out probes is equivalent to averaging independent static signs and a uniform stopping time.

## Limits

It controls an average, not each mean. A drop in variance can pay for a large displacement. The factor 16 uses Appendix A normalization. I did not audit the adaptive estimates or circuit complexity.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No immediate use seen. This calculation needs unitary real-time energy conservation. Substitution of a Euclidean contraction destroys the commutation and state identities behind it.
