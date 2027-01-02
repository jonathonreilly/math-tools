---
name: A global square-root bound from the Sylvester derivative
does: Control Hilbert–Schmidt error of positive square roots by a weighted quadratic residual at a single reference.
use_when: Trace-class matrices have very small eigenvalues and a local Taylor remainder would depend on dimension.
kind: comparison
field: Quantum information
status: proved
checked: I checked the noncommuting trace pairing, compression and sharp scalar example.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental Lemma 7, PDF pp. 50–51, (S113)–(S119), and Lemma 1, (S23)–(S25)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(A,B\ge0\) be trace-class operators on a Hilbert space with \(\mathrm{supp}\,A\subseteq\mathrm{supp}\,B\). On the support of \(B\) choose an orthonormal eigenbasis with eigenvalues \(b_i>0\). If
\[
 E_B(A)=\sum_{ij}\frac{|(A-B)_{ij}|^2}{(\sqrt{b_i}+\sqrt{b_j})^2}<\infty,
 \qquad\text{then}\qquad
 \|\sqrt A-\sqrt B\|_{\rm HS}^2\le4E_B(A).
\]
Neither equal trace nor commutation is required. If \(\sqrt B\) belongs to a closed linear space of Hilbert–Schmidt operators, the same bound holds for the squared distance of \(\sqrt A\) to that space.

## Why it works

**CHECKED.** In finite dimension restrict to the support, put \(C=\sqrt B,\ Y=\sqrt A-C,\ L(Z)=CZ+ZC\). The inverse \(L^{-1}(Z)=\int_0^\infty e^{-tC}Ze^{-tC}\,dt\) preserves positivity and is self-adjoint for the trace pairing. Then
\[
 X=L^{-1}(A-B)=Y+L^{-1}(Y^2),\qquad L^{-1}Y\ge-I/2.
\]
Pair with \(Y\) and move the inverse to that factor. Since \(Y^2\ge0\), \(\mathrm{Tr}(YX)\ge\|Y\|^2_{\rm HS}/2\). Cauchy–Schwarz gives the claim. Compress both inputs to \(b_i\ge1/j\). The residual sum increases to the one stated and the compressions converge in trace norm. For positive \(S,T\), pair \(S-T\) with the sign of \(\sqrt S-\sqrt T\). In a difference eigenbasis the diagonal of the sum of roots dominates the absolute difference. Thus the squared root distance is at most \(\|S-T\|_1\), justifying passage to the limit.

## Limits

**CHECKED.** \(A=0,B=1\) needs the factor four. A rank-one reference misses any off-support excitation. For a diagonal error of size \(u\) on a level of weight \(b\), the cost is \(u^2/(4b)\). A uniform constant does not imply a uniform residual.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** Compare normalized transfer powers at adjacent resolutions after identifying their Hilbert spaces. Optimize away a basis rotation before charging the error. Test the smallest populated tail eigenvalues and the weak U(1) flow. See the pressure test in [coverage](../coverage/2026-12-23.md). A sharper diagonal estimate suffices if the aim is only leakage out of a single state.
- **PROVED · Bosonic quantum error correction (2026-12-26).** Project onto operators scalar on the logical factor and take \(B=I_{\rm logical}\otimes D\). Dividing by logical dimension bounds the recovery infidelity. The proof avoids a fixed spectral floor for \(D\).
