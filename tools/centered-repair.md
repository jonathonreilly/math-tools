---
name: Repairing stationary equations in centered jump factors
does: Obtain a right inverse for the dissipative response even at a singular noise covariance.
use_when: An approximate Lindblad construction contains a full single-site Pauli frame and needs a positive exact correction.
kind: construction
field: Quantum dynamics
status: proved
checked: CHECKED by Codex on the real derivative, centering identity and Pauli weight. No six-spin rank or convergence radii certified.
source: https://hexagonmath.org/2612.07510v1 — Appendix on factor submersion and centered repair, section on residuals to optimized tails · [TeX 16](../work/16.txt) lines 498, 779, 859
found: 2026-12-27
---

## Statement

PROVED. On \(n\) qubits let \(\rho\ge mI\) be a density with \(m>0\). Take traceless complex \(l_j\) satisfying
\(\sum_j\|T(l_j)\|_F^2\ge\alpha\sum_{s,a}\|T(S_{sa})\|_F^2\)
for every complex-linear matrix map \(T\), \(\alpha>0\), where \(S_{sa}\) ranges over the three Pauli matrices on each site. For \(F(l)=\sum_j(l_j\rho l_j^*-\{l_j^*l_j,\rho\}/2)\), its real derivative \(U\) on traceless variations onto traceless Hermitians has a right inverse of norm at most \(1/(\sqrt{32\alpha}\,m)\) in ordinary Frobenius norms. For an analytic stationary equation with this factor derivative at a zero, analytic seed residual \(O(t^q)\), \(q\ge1\), admits a correction of order \(O(t^q)\) near zero.

## Why it works

CHECKED. For traceless Hermitian \(O\), \(U^*O\) has components \(2P_0G(l_j)\) with \(G(L)=OL\rho-L(\rho O+O\rho)/2\), \(P_0\) trace removal. For a Pauli \(S\), \(\operatorname{Tr}G(S)\) is imaginary, so
\(S P_0G(S)+(P_0G(S))^*S=\{SOS-O,\rho\}\).
This yields \(\|P_0G(S)\|_F\ge m\|SOS-O\|_F\). A Pauli word of weight \(w\) anticommutes with \(2w\) generators, contributing \(8w\) to the squared multiplier. Apply the frame bound and restrict corrections to \(U^*(UU^*)^{-1}z\). The implicit function theorem now acts with identity derivative. Squared leakage from exactly local seed factors costs \(O(t^{2q})\).

## Limits

Global variations allowed. The lower eigenvalue and frame bound must survive any proposed scaling. The result alone gives no lower bound on the best tail.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, failed with this constant. A normalized full density in dimension \(d\) has \(m\le1/d\). A useful analogue would need a weighted local response estimate on the invariant algebra.
