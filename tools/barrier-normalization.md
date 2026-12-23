---
name: Common transfer normalization for resonance and threshold
does: Eliminate an opaque barrier scale between a resonance width and a late-time nonescape coefficient.
use_when: Two spectral regimes see the same rank-one limit of a transfer matrix.
kind: comparison
field: One-dimensional scattering
status: conditional
checked: Codex checked the bounded-energy integral comparison and prefactor algebra, no Lean replay
source: https://arxiv.org/abs/2612.35487 (7)–(12), pp. 2–3, supplement S1–S3 and Table S7, pp. 7–11 and 32
found: 2026-12-22
---

## Statement

CITED inputs from the companion analysis [17] in the paper, PROVED algebraic consequence. In units \(\hbar=2m=1\), take the Dirichlet half-line Hamiltonian \(-\partial_x^2+q^2U(x-a)\), \(a>0\), with \(U\) zero outside \([0,\ell]\), \(\ell>0\), bounded, nonnegative, piecewise continuous on finitely many pieces and of positive integral on every nonempty subinterval of positive length in the barrier. Hold geometry and profile fixed. Start with \(\sqrt{2/a}\sin(kx)\) on \((0,a)\), zero elsewhere, \(k=\pi/a,\ E=k^2\). Write \(C_q=\lim_{t\to\infty}t^3\int_0^a|\psi_q(t,x)|^2dx\), and \(\Gamma_q=-2\operatorname{Im}z_q\) for the first resonance approaching \(E\).

Let \(T\) transport value and slope across the barrier at zero energy, \(K=T_{21}\). Given \(T_{22}=o(K)\), \(K^2\Gamma_q\to4k^3/a\), and the threshold formula \(C_q=a^3|J|^2/[12\pi(aK+T_{22})^4]\), \(J=\int_0^a x\psi_q(0,x)dx\), then
\[
 \lim_{q\to\infty}\frac{E^3 C_q}{(\Gamma_q/E)^2}=\pi/96 .
\]

## Why it works

CHECKED. The zero-energy solution \(c\) with data \((1,0)\) is positive increasing. At bounded complex energy \(z\), divide the analogous solution by \(c\) to get \(r\), with \((c^2r')'=-zc^2r\). For \(u<v\), convexity and the differential equation give \(c(v)/c(u)\ge1+q^2\int_u^v(v-s)U(s)ds\). Dominated convergence on the triangle makes the integrated kernel \((c(u)/c(v))^2\) small. Thus \(\|r-1\|_\infty\le o(1)\|r\|_\infty\). This explains the shared scale. Substituting \(|J|^2=2a^3/\pi^2\) gives the displayed constant.

## Limits

The first-column check does not establish the pole or the threshold remainder. These rely on the companion, whose proofs and formalization I did not replay. The long-time limit comes first. Coherent preparations with \(J=0\) cancel the leading tail.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), failed as a spectral-gap test. The setup has continuum down to zero even when a resonance is very narrow. Vanishing of one leading overlap is particularly unsafe as evidence for a gap.
