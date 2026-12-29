---
name: Comparing free energies with ordered boundary labels
does: Extends a partition-function comparison under separate boundary fields to a coupled system at a cost in conditional information.
use_when: A simultaneous boundary replacement fails but successive label prefixes preserve the appropriate contact marginals.
kind: comparison
field: Quantum statistical mechanics
status: conditional
checked: Codex derived the entropy difference, checked signs and examined the classical leaf case.
source: https://doi.org/10.5281/zenodo.25648073 §§9.2–9.3, Lemma 9.4 and Theorem 9.6, pp. 9–11.
found: 2026-12-26
---

## Statement

PROVED conditional implication. Work in finite dimensions with disjoint systems \(A,V,X_1,\ldots,X_p\), disjoint \(M_i\subset A,\ N_i\subset V\), \(B_i=M_iN_i,\ X=\prod X_i\). Write \(J_\pm=H_\pm(A)+H_V+\sum H_i(X_iB_i)\), \(Z(J)=\operatorname{Tr}e^{-J},\ \gamma=e^{-J_-}/Z(J_-)\). Use natural logs. Assume

1. For **all** Hermitian \(Y_i\) on \(M_i\), \(\log Z(H_++\sum Y_i)\ge\log Z(H_-+\sum Y_i)-\delta_0\).
2. For any compatible hub state \(\tau_{AV}\) and leaves \(\nu_{X_iB_i}\) agreeing on \(B_i\),
\[
 S(\tau)+\sum S(X_i|B_i)_\nu-\langle H_++H_V\rangle_\tau-\sum\langle H_i\rangle_\nu\le\log Z(J_+)+\delta_* .
\]
Here compatible means pairwise marginal agreement only. \(S\) is von Neumann entropy.
3. Take a trial state \(\Omega_{LAVX}\) with finite classical labels \(L=(L_i)\). Put \(\alpha_l=\Omega_{A|l},\ \beta_l=\Omega_{V|l}\). For each positive-probability prefix \(u=L_{\le i}\) require \(\Omega_{B_i|u}=\mathbb E[\alpha_{l,M_i}\otimes\beta_{l,N_i}\mid u]\).

Then, with \(D\) relative entropy and \(I\) conditional mutual information,
\[
 \log Z(J_+)-\log Z(J_-)\ge
 -\delta_0-\delta_*-D(\Omega_{AVX}\Vert\gamma)
 -\sum_i I(L_i:AV\setminus B_i\mid B_i L_{<i})_\Omega
 +I(A:V\mid L)_\Omega .
\]

## Why it works

CHECKED. At prescribed marginals \(\mu_i\) the maximum of \(S-\langle H\rangle\) equals the infimum over \(Y_i\) of \(\log Z(H+\sum Y_i)+\sum\operatorname{Tr}Y_i\mu_i\) by closed concave duality. Thus replace each \(\alpha_l\) by a plus optimizer with those marginals and pair it independently with \(\beta_l\). This gains the last conditional information in the conditional entropy. In the entropy of mixing expand \(I(L:AV)\) in order. The new terms dominate the contributions of \(B_i\), unchanged by prefix agreement. Only the displayed leakage is lost. Apply assumption 2 and use \(S(AVX)\le S(AV)+\sum S(X_i|B_i)\) on the old side. The trial free energy differs from \(\log Z(J_-)\) by exactly \(-D\).

## Limits

CITED in the source for assumption 2 is a separate geometric estimate. CHECKED for classical tables with \(\delta_*=0\) by adjoining independent conditional leaves \(P(X_i|B_i)\) to the hub. Labeling all of \(M_i\) makes the classical prefix test automatic and leakage zero, so in that setting the real difficulty can move entirely into assumption 1. I did not verify the companion results.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed for the direct closing-slice comparison of a rewired seam (+) to uncoupled copies (−). See [opposite central fields](frustrated-seam.md). The cost can grow as \(\beta D^3\). ARGUED, open for restricted fields or different collars. Check which tilted states the dual optimizer actually needs. Compact Haar variables also require a measure-theoretic version.
- Two-dimensional thermal triviality (2026-12-26) — ARGUED, open. Try local measured labels and calculate their leakage before invoking any decay estimate. The paper leaves the general label construction open.
