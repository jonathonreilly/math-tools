---
name: Rayleigh quotients with sign-dependent deletions
does: Extract a positive spectral lower bound from a vector of negative local cross integrals.
use_when: One may vary the domain along with a trial vector and cannot bound all pairwise interference.
kind: counterexample
field: Time-frequency analysis
status: proved
checked: Codex checked the sign expansion, normalization and cap exponent
source: https://hexagonmath.org/2612.08059v1 §§3–4, especially the last paragraph of Random-sign selection of a positive quadratic form
found: 2026-12-26
---

## Statement

**PROVED** Let \(I_E\) integrate a Hermitian form density over \(E\subset B\) on the span of unit Hilbert vectors \(g,g_1,\dots,g_M\). Assume integrability and nonnegative pointwise diagonal densities for those vectors. Take pairwise disjoint measurable \(D_j\subset B\) such that every deletion of a subcollection is admissible. Set \(b_j=-\Re I_{D_j}(g,g_j)\ge0\), \(b\ne0\). For some signs \(\sigma_j\), with
\[
 E=B\setminus\bigcup_{\sigma_j=1}D_j,\qquad
 f=g+\sum_j\sigma_j b_jg_j/\|b\|_2\ne0,
 \qquad I_E(f,f)/\|f\|^2\ge \|b\|_2/2 .
\]

## Why it works

**CHECKED** Under fair independent signs, the mask is affine in the signs. Its product with \(\sigma_i\sigma_j\) for distinct indices has mean zero. Its first coefficient in direction \(j\) is \(-1_{D_j}/2\), so the base cross terms give \(\sum b_j^2/\|b\|_2\). The expected norm squared is two. Average the quotients with weights proportional to the norm squared, dropping zero vectors.

**PROVED** For Gaussian Wigner packets the phase on a tangent chart is \(2Rv_1\) in turns. Half-integer fringes support disjoint cuts of depth \(10^{-4}R^{-3}\). **CHECKED** In dimension \(2d\), each cap costs order \(R^{-3}R^{-(2d-1)}\), and a chart holds order \(R^{2d-1}\) caps. That leaves order \(R^{-3}\) per chart, giving \(R^{d-7/2}\) from order \(R^{2d-1}\) charts.

## Limits

Overlaps can introduce quadratic mask terms. A fixed domain removes the first coefficient. I did not check the analytic smoothing argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No direct use for an upper bound on fixed Wilson partition functions. The admissible domain cannot depend on the state.
- **ARGUED** The low-dimensional convex Wigner cutoff problem. This packing gives no growth for \(d\le3\).
