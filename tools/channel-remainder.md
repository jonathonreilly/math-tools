---
name: Freeze a channel to expose an exact information remainder
does: Convert a non-Shannon mixture inequality into a sum of conditional divergences and within-row costs.
use_when: An input can be decomposed many ways without changing the mechanism generating the outputs.
kind: bound
field: Information theory
status: proved
checked: Codex checked the entropy cancellation and all signs by expansion.
source: https://arxiv.org/pdf/2612.41194v1, §III, pp. 24–29, Theorem 2 and Proposition 1
found: 2026-12-26
---

## Statement

PROVED. Use finite alphabets, \(m\ge2\), input \(S=(C,D)\) with law \(q=\sum_t\lambda_t r_t\) (finite probability mixture, positive weights), and a fixed joint channel \(W(X_1,\dots,X_m\mid S)\). Under any input \(r\), write
\[
K(r)=\sum_i H_r(X_i)-H_r(X)+\sum_i I_r(C;D\mid X_i),\qquad
g(r)=mI_r(C;D)-H_r(S).
\]
Set \(J_r(U|V)=\sum_v P_r(v)D_{\rm KL}(P_r(U|v)\Vert P_q(U|v))\), ignoring zero weights. With brackets denoting averaging over \(r_t\),
\[
K(q)-g(q)+\langle g\rangle
=\left\langle K(r)+J_r(S|X)+\sum_i[J_r(X_i|C)+J_r(X_i|D)]\right\rangle\ge0 .
\]

## Why it works

CHECKED expand \(I(C;D)-I(C;D|X_i)\) as \(H(X_i)-H(X_i|C)-H(X_i|D)+H(X_i|S)\). Then \(g-K\) equals \(H(X|S)+\sum_iH(X_i|S)-H(S|X)-\sum_i(H(X_i|C)+H(X_i|D))\). The first terms are affine. Each negative conditional entropy contributes its conditional KL gap. Equality requires every row cost and every displayed divergence to vanish. Conditional input laws given an existing label supply the mixture without guessing a new auxiliary alphabet.

## Limits

Do not substitute different channels in different rows. The identity holds for a synthetic joint law with the label conditionally independent of the outputs given the input. I did not check the countable-alphabet extension.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, untested. Use opposite cuts as input and two separating slabs as outputs. A label that identifies a common flux can consume the entire signal. Check for vanishing conditional divergences in a copied-bit model before expecting strict contraction.
- Four-variable entropy region (2026-12-26) — ARGUED, open. Search for linear combinations with the same affine plus negative-conditional-entropy decomposition.
