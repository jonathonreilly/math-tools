---
name: Positive quadrature after extracting spectral zeros
does: Turn a sign-changing band profile into a short real tensor train with a factorial absolute error bound.
use_when: Sign changes can be factored at known roots and the remaining window is positive.
kind: bound
field: Harmonic analysis and tensor networks
status: proved
checked: Reader checked polynomial degree, a stronger real-axis Taylor bound, bit ranks and normalization. Prolate eigenvalue estimates not checked.
source: https://arxiv.org/pdf/2612.40057v1 §§II–III, equations (12)–(26) and Appendix A
found: 2026-12-26
---

## Statement

PROVED with an extra factor \(e^\Gamma\) in the error. CHECKED variant. Let ν be an even probability on [−1,1] with at least χ support points. Let P be monic real of degree ℓ with all roots there and parity ℓ. For Γ≥0 set
\[
 v(x)=i^{-\ell}\int P(s)e^{i\Gamma sx}d\nu(s),\qquad m=2\chi-\ell\ge1.
\]
Let w use its χ-node Gaussian rule for ν. On |x|≤1,
\( |v-w|\le E=2^{\ell+1}\Gamma^m/m!\).
On the grid \(x_j=(2j+1-N)/N\), N=2ⁿ, the vector w has a real binary matrix product representation of bond dimension ≤χ. If \(\sqrt N E<\|v\|_2\) for the sampled vector, the unit vectors differ by at most \(2\sqrt N E/\|v\|_2\).

## Why it works

CHECKED. Divide the original real signed profile by its nodal polynomial, fix its global sign, and extract the mass to get ν. Taylor terms through m−1 times P have degree ≤2χ−1 and cancel. The real-parameter integral remainder costs at most \(|\Gamma sx|^m/m!\) since all derivatives of the unit-frequency exponential have modulus one. Each positive rule has mass one and \(|P|\le2^\ell\). Pair opposite nodes by symmetry. Each resulting cosine or sine is one entry of a product of planar rotations, one for the constant phase and one per bit of j. Direct sums cost two per pair and one for a zero node. Normalize by the triangle and reverse triangle inequalities.

## Limits

Wrong roots can destroy positivity. Approximate nodes, mass loss and cancellation in the sampled norm need separate bounds. At fixed physical bandwidth Γ can stay bounded even when N grows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for a direct temporal trace approximation. A fixed frequency window omits arbitrarily many transfer levels. Add many eigenvalues just outside the window and test the total omitted trace. A uniform positive tail bound would have to come first.
