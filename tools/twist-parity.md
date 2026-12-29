---
name: A parity lift for opposite twists
does: Compare complex-phase character interactions with an untwisted reference even on cyclic factors of even order.
use_when: Doubling variables into a sum and a difference fails because two is not invertible.
kind: comparison
field: Finite-group statistical mechanics
status: proved
checked: Codex checked the preimage count and the two-copy products by hand.
source: https://zenodo.org/records/25653821/files/03_Center_Flux_and_Peaked_Weights.pdf?download=1 (Paper III pp. 19–20, equation (F1))
found: 2026-12-26
---

## Statement

PROVED. On \(S=\prod_i\mathbb Z/d_i\) with uniform measure take finitely many characters with angles \(A(s)=2\pi\sum_i m_{Ai}s_i/d_i\). Write \(Z_h(\theta)\) for the mean of \(\exp\sum_A\Re(h_Ae^{i(A(s)+\theta_A)})\). If \(b_A\ge|h_A|\) are real and \(\theta_A\) arbitrary, then
\[
 Z_b(0)\sqrt{Z_h(\theta)Z_h(-\theta)}\ge Z_b(\theta)Z_h(0).
\]
At zero twist every character \(e^{iC}\) satisfies \(|\mathbb E_h e^{iC}|\le\mathbb E_b e^{iC}\).

## Why it works

CHECKED. Split each nonzero reference weight into two halves with phases averaging to \(h_A/b_A\), reducing to \(h_A=b_Ae^{i\phi_A}\). Choose independent fair parity bits and conditionally independent uniform \(x_i,y_i\bmod 2d_i\) of the selected common parity. Then \((x+y)/2,(x-y)/2\bmod d_i\) are independent uniform by two preimages per coordinate. Negation preserves each conditional law.

Cosine addition in two replicas and expansion with nonnegative coefficients \(c\) (parity probability times \(\prod(2b_A)^{v_A}/v_A!\)) give the two diagonal sums \(\sum cU(\phi\pm\theta)^2=Z_b(0)Z_h(\pm\theta)\) and the cross sum \(\sum c U(\phi+\theta)U(\phi-\theta)=Z_b(\theta)Z_h(0)\). Here \(U(\psi)\) averages \(\prod\cos(\pi\sum_i m_{Ai}x_i/d_i+\psi_A/2)^{v_A}\) given parity. Apply Cauchy–Schwarz. Inserting the difference of a reference cosine and a phased test cosine gives twice a sine square after negating the second variable. Optimize the test phase.

## Limits

ARGUED. Opposite twists can differ, so the product cannot generally be replaced by either factor. The construction uses commuting character angles.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worth checking charged-sector comparisons conditional on the continuous background. A neutral character is identically one, immediately killing a neutral-gap inference. No independent Wilson estimate.
