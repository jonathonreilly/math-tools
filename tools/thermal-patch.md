---
name: Supported modular reversal from a rectangular kernel
does: Build one exactly supported thermal jump and a coherent correction for any faithful Gaussian target.
use_when: A prescribed patch contains more than half of the fermion modes.
kind: construction
field: Fermionic open systems
status: proved
checked: CHECKED by Codex on the kernel dimension, exponential identity and sign of the coherent correction. No low-temperature ring tables replayed.
source: https://hexagonmath.org/2612.07505v1 — Section on compact thermal reversal, proposition on more than half the modes · [TeX 11](../work/11.txt) line 201
found: 2026-12-27
---

## Statement

PROVED. For \(2N\) Majoranas \(w\) with \(\{w_j,w_k\}=2\delta_{jk}\), \(K=i w^T A w/4\), \(A\) real antisymmetric, \(\rho\propto e^{-\beta K}\) at finite real \(\beta\), choose any patch \(P\) of \(R>N/2\) modes and complement \(B\). Write \(T=\tan(\beta A/4)\). Choose real \(u\ne0\) supported in \(P\) with \(T_{B,P}u_P=0\). Then \(L=((I-iT)u)^T w\) is a nonzero patch jump. In an energy basis let
\[
H_{mn}=\tfrac i2\tanh(\beta(E_m-E_n)/4)(L^*L)_{mn}.
\]
This Hermitian quadratic operator makes \(-i[H,\rho]+L\rho L^*-\{L^*L,\rho\}/2=0\).

## Why it works

CHECKED. There are at least \(4R-2N\) real kernel dimensions. Writing \(u=\cos(\beta A/4)x\) gives coefficient \(e^{-i\beta A/4}x\), hence \(L\sqrt\rho=\sqrt\rho L^*\) by commuting \(K\) through \(w\). The dissipative multiplier of \(L^*L\) is \(-(\sqrt{p_n}-\sqrt{p_m})^2/2\), canceled by the Hamiltonian since the hyperbolic tangent is the difference over sum of those roots in order \(n,m\). Commutation by \(K\) preserves quadratics. CITED modular reversal machinery underlies this step.

## Limits

The correction may be global. One jump need not mix. The half threshold is sufficient. At equality the rectangular argument loses its slack.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. A local modular image with controlled correction would concern the chosen dynamics of a sampler.
