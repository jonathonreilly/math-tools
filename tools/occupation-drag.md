---
name: Eliminating a switching time from the drag test
does: Compares thermal noise and induced friction using only a force contrast and a derivative of log odds.
use_when: A slowly driven contact is dominated by switching between two configurations.
kind: comparison
field: Nonequilibrium statistical mechanics
status: proved
checked: CHECKED here by solving the two-state master equation, no finite-mass theorem checked
source: https://arxiv.org/pdf/2612.41444v1 pp. 3 and 6, equations (7)–(8) and two-state calculation
found: 2026-12-26
---

## Statement

PROVED within the two-state model. At fixed coordinate \(Q\) take a stationary continuous-time two-state chain with positive differentiable rates \(k_{01},k_{10}\), sum \(k\), probabilities \(p_i\), and deterministic state forces \(F_i\). Put \(D=F_1-F_0\), \(\Lambda=\log(p_1/p_0)\). For the centred force, its one-sided integrated covariance \(B\) and the first-order adiabatic lag coefficient \(\gamma\) (force correction \(-\gamma\dot Q\)) satisfy
\[
 B=p_0p_1D^2/k,\qquad \gamma=p_0p_1D\Lambda'/k .
\]
At inverse temperature \(\beta>0\), \(\gamma>\beta B\) iff \(D(\Lambda'-\beta D)>0\).

## Why it works

CHECKED. The occupied-state indicator has centred autocovariance \(p_0p_1 e^{-kt}\). In the driven equation \(\dot p=-k(p-p_1(Q))\) the linear, zero-frequency lag is \(-p_1'\dot Q/k\), and differentiation of the logistic function gives \(p_1'=p_0p_1\Lambda'\). Both coefficients thus contain the same residence-time factor. Cancellation within a state can reduce force noise quadratically while the lag shrinks linearly.

## Limits

ARGUED. Intrawell noise, extra slow states and finite drive frequency can spoil the comparison. At \(D=0\) both coefficients vanish. The full nonlinear result is referred to a supplement absent from this version. The physical double-well reduction is an approximation.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed. With equilibrium Boltzmann weights and conjugate force, \(\Lambda'=\beta D\) for a fixed partition of states. This excludes the proposed strict surplus even before a continuum limit.
