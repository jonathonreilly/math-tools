---
name: A dyadic flux estimate for a large-weight Casimir recurrence
does: Obtains polynomial tail decay from boundedness without paying the size of the initial weight for the first difference.
use_when: A slowly varying second-order recurrence has an oscillatory limiting system near a repeated root.
kind: decay-and-gaps
field: Spectral theory
status: proved
checked: Codex checked the rationalization, two telescopings, norm and uniform double-root estimates. The source of boundedness for automorphic coefficients was not verified.
source: https://doi.org/10.5281/zenodo.25648357 §3 and Appendix B, pp. 19–20, (B.5)–(B.14)
found: 2026-12-26
---

## Statement

**PROVED** for the paper's coefficients. **CHECKED** as the following recurrence implication. Take \(t\ge3,\ d\in\mathbb Z,\ \mu\ge1/4,\ U=1+|d|+\mu\), and
\[
 b_k=\sqrt{((k+1/2)^2+t^2)((k+d+1/2)^2+t^2)} .
\]
If \(|I_k|\le M\) for all integers \(k\ge0\) and
\[
 b_k I_{k+1}+b_{k-1}I_{k-1}=(2k(k+d)+2(1/4+t^2)-\mu)I_k\quad(k\ge1),
\]
then for \(N=\lceil C t U^4\rceil\) with sufficiently large absolute \(C\),
\(\ |I_k|\lesssim U^2M(N/k)^{1/8}\) for \(k\ge N\).

## Why it works

**CHECKED.** With \(u=k+1/2,\ B=u(u+d)+t^2\), one has \(b_k-B=d^2t^2/(b_k+B)\). Thus \(e_k=b_k+b_{k-1}-2k(k+d)-2(1/4+t^2)\) is nonnegative and \(O(t^2U^2/k^2)\) on the tail. Put \(W_k=b_{k-1}(I_k-I_{k-1})/k\). Exactly,
\[
 (k+1)W_{k+1}=kW_k-(\mu+e_k)I_k,\qquad
 I_{k+1}-I_k=(k+1)W_{k+1}/b_k .
\]
On \([N,2N)\) sum the first identity and substitute into the sum of the second. Then \(I_{2N}-I_N=NW_N\sum_{k=N}^{2N-1}1/b_k+O(UM)\). The multiplier of \(W_N\) is comparable to one. This saves the full factor \(N\) lost by bounding a difference absolutely.

The vector step on \((I_k,W_k)\) is \(1+A/k+O(U^2/k^2+t^2U^2/k^3)\), \(A=\left(\begin{smallmatrix}0&1\\-\mu&-1\end{smallmatrix}\right)\). Since \((A+1/2)^2=-(\mu-1/4)1\), exponentiation and \(|\sin(sv)/v|\le s\), including \(v=0\) by continuity, give \(\|\exp(sA)\|\lesssim U(1+s)e^{-s/2}\). Use \(\|V\|_*=\sup_{s\ge0}e^{s/4}\|\exp(sA)V\|\), between \(\|V\|\) and \(O(U)\|V\|\). The step differs from \(\exp(A/k)\) in this norm by \(O(U^3/k^2+t^2U^3/k^3)\le1/(16k)\). Each step contracts by at least \(1/(8k)\). Multiply and use \(|W_N|\lesssim UM\).

## Limits

The sign and size of \(\mu\) matter. At zero and \(d=0\), constants solve the equation. Negative discrete-series parameters require a different argument in the paper. A bound on a tail beyond a growing \(N\) cannot control the first \(N\) channels.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open as a tail test.** Derive the first two spin recurrences of an actual character expansion with its recoupling terms. If they are not closed, or a neutral mode survives subtraction, the scalar proof fails. Even a successful large-spin tail leaves low spins and physical time to control.
