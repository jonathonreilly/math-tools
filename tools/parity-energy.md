---
name: Parity-constrained splitting of matrix energies
does: Pay an absolute triangular Haar coefficient from a positive increment under the four compatible children.
use_when: Children have pairwise independent signs subject to a triple constraint and the inputs live on pairs of vertices.
kind: multiscale
field: Dyadic harmonic analysis
status: proved
checked: CHECKED by Codex, child normalizations, midpoint support, telescoping weights and final constant
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-dyadic-triangular-Hilbert-form-October-5-2026/dyadic-triangular-hilbert.pdf §§1–5
found: 2026-12-26
---

## Statement

**PROVED** For cyclic indices modulo three take real finite matrices \(W_v:H_{v+1}\to H_v\) and diagonal Haar sign matrices \(D_v\). Set \(e(W)=\sum_v\operatorname{tr}((W_vW_v^*+W_{v-1}^*W_{v-1})^{3/2})\). For uniform signs with \(s_0s_1s_2=1\) let \(C_v=(I+s_vD_v)^{1/2}\) and \(W_v(s)=C_vW_vC_{v+1}\). Then
\[
 |\operatorname{tr}(D_0W_0D_1W_1D_2W_2)|
 \le (10\sqrt2/3)\,[E e(W(s))-e(W)] .
\]
**CHECKED by hand · Strengthening here.** The same bound holds with \(10/3\) for arbitrary symmetric contractions \(D_v\). This improves the dyadic constant below from \(40\) to \(20\sqrt2\).

## Why it works

**CHECKED** Use \(R_v=[W_v\ W_{v-1}^*],\ T_v=R_v^*R_v,\ U_v=R_v^*D_vR_v\) and the Hessian \(b\) of \(\Phi(T)=\operatorname{tr}T^{3/2}\) from [triangle-hessian](triangle-hessian.md). Condition on \(s_v\). Each other \(C_w^2\) averages to identity and there is no product of the two neighbors in the row Gram. Jensen, then swapping the Gram to the column space, gives at least \(\Phi(T_v+s_vU_v)\). Since \(-T_v\le U_v\le T_v\), all interior interpolants \(T_v+tU_v\) have common support and lie below \(2T_v\). The paper uses this order bound to pay \(b_{T_v}(U_v)/(2\sqrt2)\) from the midpoint gap.

**CHECKED** Improve it by averaging opposite Hessians **before** comparison. By convexity in the base matrix their mean is at least \(b_{T_v}(U_v)\) for \(0\le t<1\). Integrating with weight \(1-t\) gives half that cost, by continuity at the endpoints. Now apply the \(5/3\) trace inequality. Only conditional means of the neighboring squares and contraction were used. The new local coefficient is \(10/3\). The same telescoping with three normalized inputs gives \((10/3)2\sqrt2\cdot3=20\sqrt2\).

**PROVED** For real \(F_v\in L^3([0,\infty)^2)\) take all triples of dyadic intervals of length \(2^k\) with indices whose bitwise XOR is zero. With \(h_I\) the left-half indicator minus right-half indicator, the sum over those triples and any finite set of integer scales of
\[
 \left|2^{-k}\int_{\prod I_v}\prod_v F_v(x_v,x_{v+1})h_{I_v}(x_v)\,d^3x\right|
\]
is at most \(40\prod\|F_v\|_3\). On step inputs multiply each entry by square roots of both atom probabilities. Then the coefficient is \(2^{2k}\) times the local trace and each child weight is a quarter. Pairs determine the third interval. The total weighted energy per scale is at most \(2\sqrt2\sum\|F_v\|_3^3\) by the Hilbert–Schmidt bound. Telescope, normalize the three inputs separately and use density.

## Limits

**ARGUED** Conditional neighbor bias would introduce first-order terms. The limiting density argument was not rechecked. Absolute summation here uses XOR geometry.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Open for the midpoint estimate alone. Test the two-child split on normalized slab rows in [split-purity](split-purity.md). Imposing an XOR rule on Wilson characters would miss neutral excitations. A center-blind contrast with positive residual purity loss kills that choice.
