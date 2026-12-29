---
name: Concavity after dividing out a homogeneous interaction
does: Convert a dilation law of trial energies into a stiffness bound even when the optimizing state changes.
use_when: Unitary rescaling fixes the admissible states and one interaction scales exactly linearly in inverse length.
kind: bound
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex by scalar differentiation, an arbitrary-dimension chain rule and the free scaling case
source: https://hexagonmath.org/2612.07196v1 §2, concavity theorem and stiffness corollary
found: 2026-12-26
---

## Statement

PROVED in dimension three. Consider finitely many particles of fixed masses \(m_i>0\), charges and statistics in a Dirichlet box \(L\Omega\) of fixed bounded shape \(|\Omega|=1\), volume \(V=L^3\). The interaction is \(\sum_{i<j}q_iq_j/|x_i-x_j|\), kinetic energies \(p_i^2/(2m_i)\) or \(\sqrt{c^2p_i^2+m_i^2c^4}-m_ic^2\) with \(p_i^2\) the Dirichlet momentum square. Assume stability for each \(L\) and a finite energy infimum \(E(V)\) over density matrices of entropy at least a fixed \(S\) with finite kinetic and potential expectations. Use the displayed zero of energy. Then \(G(a)=E(a^{-3})/a\) is nondecreasing and concave. Wherever twice differentiable,
\[
 P=-E'(V),\quad B=VE''(V),\qquad 3PV\ge E,\quad B\le2P-\tfrac29 E/V .
\]

## Why it works

CHECKED. Dilation preserves entropy and statistics. On a fixed trial state the scaled interaction is constant. The scaled nonrelativistic kinetic term is linear. For positive momentum magnitude \(p\) its relativistic counterpart is \(pc(\sqrt{1+x^2}-1)/x,\ x=ap/(mc)\). The dimensionless derivative \(1/[\sqrt{1+x^2}(1+\sqrt{1+x^2})]\) is positive decreasing. Spectral averaging and then the infimum over the same trial set preserve both inequalities.

In dimension \(d\) under the same scaling assumptions, \(a^2G'=dPV-E\) and \(a^3G''=d^2 BV-d(d+3)PV+2E\). When \(E\) is proportional to \(V^{-2/d}\) the second expression vanishes. No differentiable minimizer is required.

## Limits

ARGUED. An additive energy offset changes the scaled curvature. Scale-dependent constraints and running couplings require separate terms. I did not audit the strain, astrophysical or experimental applications.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct transfer. Physical changes of length along a Wilson renormalization trajectory change the effective coupling. Even exact scale concavity would need a separate quantitative residual bound.
