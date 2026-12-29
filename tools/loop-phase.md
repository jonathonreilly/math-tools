---
name: Realizing repeated-orbit weights by a unitary loop
does: A lossless two-channel scattering matrix realizes a geometric sequence of Fourier weights and exposes cancellation in the normalized determinant.
use_when: Desired coefficients are lengths times powers of a return amplitude.
kind: construction
field: Spectral theory of metric graphs
status: proved
checked: CHECKED by Codex by eliminating the loop and recomputing the functional-equation quotient
source: https://doi.org/10.5281/zenodo.25656112 §§8–10, Theorems 8.5–8.6, 9.2, 9.5, pp. 26–32
found: 2026-12-26
---

## Statement

PROVED. Fix length ℓ>0, real 0<a<1 and b=√(1−a²). Send loop return and external input through the orthogonal matrix with rows (a,b),(b,−a). For a phase z=exp(irℓ), r real, unit input and outgoing loop amplitude c, the output S satisfies
\[
 c=azc+b,\qquad S=bzc-a=(z-a)/(1-az),\qquad
 -i S^{-1}S'=\ell+2\ell\sum_{k\ge1}a^k\cos(kr\ell).
\]
With one loop per prime, ℓ=log p and a=p^{−σ}, the product of S/z converges absolutely for σ>1 to ζ(σ−ir)/ζ(σ+ir). For σ=1/2 the meromorphic quotient extends without zeros or poles in |Im r|<1/2.

## Why it works

CHECKED. Eliminate c and expand the logarithmic derivative by two geometric series. The free one-turn phase z must be removed first. Each remaining factor differs from 1 by at most 2a/(1−a). At the symmetric point the completed zeta functional equation (CITED) reduces the ratio to π^{−ir}Γ(1/4+ir/2)/Γ(1/4−ir/2). Both gamma arguments have positive real part throughout the strip.

## Limits

The direct sum of channels does not by itself give a determinant at σ=1/2. The continued ratio loses the very zeros one might try to detect. I did not audit the separate Ricci-flow or relative heat estimates.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. A trace subtraction cannot be assumed to retain singularities of either term. Check a shared factor first.
- Riemann hypothesis, CHECKED. The symmetric determinant as a zero detector fails identically by the gamma quotient. No conclusion on the zeros.
