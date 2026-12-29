---
name: Recovering the analytic endpoint term of a soft pole
does: Determine the finite soft emission term from translation of an external-line pole and conservation.
use_when: A charged line terminates at a localized interaction with an unknown analytic stress tensor.
kind: algebraic
field: Scattering theory
status: proved
checked: CHECKED by Codex by contracting with the soft momentum before expanding. No verification of the effective action.
source: https://arxiv.org/abs/2612.39790 §§4.1–4.2 equations 4.6–4.18 and footnote 25
found: 2026-12-26
---

## Statement

PROVED within the stated Ward representation. Strip common couplings and phases. For spinless momenta \(p_a\), signs \(\eta_a=\pm1\), \(\sum_a\eta_a p_a=0\), take a differentiable hard amplitude \(A\) with vanishing total orbital Lorentz generator. Assume the transverse representative is
\[
 M^{\mu\nu}=\sum_a\frac{\eta_a p_a^\mu p_a^\nu}{p_a\cdot q}
 A(\ldots,p_a+\eta_a q,\ldots)+H^{\mu\nu}(q)
\]
with symmetric analytic \(H\) and \(q_\mu M^{\mu\nu}=0\) in all generic small directions. Use the same extension of \(A\) for the shifts and derivatives. For symmetric transverse traceless polarization \(\epsilon\) away from collinear directions, the degree-zero part of \(\epsilon M\) is
\[
 \epsilon_{\mu\nu}\sum_a p_a^\nu
 \left(\frac{p_a^\mu}{p_a\cdot q}q\cdot\partial_a-\partial_a^\mu\right)A.
\]

## Why it works

CHECKED. Contract first. The denominator disappears, the constant vanishes by momentum conservation, and \(\eta_a^2=1\) gives \(H^{\mu\nu}(0)=-\sum_a p_a^\nu\partial_a^\mu A\). Its antisymmetric part vanishes by orbital conservation. Restore the pole term and expand once. The paper obtains the shifts from Fourier-transforming line endpoints and the insertion from the electric biform current contracted with a Killing vector.

## Limits

The full Ward representation matters. A differentiated curl constraint alone leaves integration constants. The formula omits intrinsic spin, distributional prescriptions at the poles and nonanalytic loop terms. I did not check the asymptotic charge algebra.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evidence for a gap estimate. This calculation starts from a massless pole and could at most test its consequences in a candidate limit.
