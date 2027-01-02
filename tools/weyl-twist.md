---
name: Compensating a central twist by a permutation of joint eigenvalues
does: Force a uniform joint spectrum by mixed traces and read off exactly which twists preserve its orbit.
use_when: Two commuting holonomies have prescribed marginals but the magnetic defect depends on their pairing.
kind: construction
field: Lattice gauge theory
status: proved
checked: CHECKED by hand, determinant and multiplicity constraints and a composite counterexample
source: https://arxiv.org/pdf/2612.35678v1 §§5.2.1 and 6, PDF pp. 30–31 and 34–35
found: 2026-12-26
---

## Statement

PROVED (classical calculation, [§6](https://arxiv.org/pdf/2612.35678v1#page=34)). Let \(m\) be prime, \(N=m^2,\ \Omega=e^{2\pi i/N},\ \omega=\Omega^m\). For commuting \(C,D\in SU(N)\), minimize
\[
 \sum_{U=C,D}(a_U|\mathrm{tr}\,U|^2-b_U|\mathrm{tr}\,U^m|^2)
 +\sum_{\ell=1}^{m-1}c_\ell|\mathrm{tr}(C^{-\ell}D)|^2
\]
with all coefficients positive. Modulo simultaneous conjugacy the minimizers have pairs
\((\Omega^j\omega^s,\Omega^k\omega^t)\), once each for \(s,t\bmod m\), with \(0\le j,k<m\). A twist by \(\Omega^q\) in either coordinate can be undone by one permutation fixing the other coordinate iff \(m\mid q\).

## Why it works

The grid attains every separate extremum. Equality in the power trace forces a single coset of roots. A vanishing sum with integral multiplicities at a primitive prime root has equal counts by the cyclotomic polynomial. The mixed traces together with \(\mathrm{tr}\,D\) are the complete Fourier transform of the sums of D-eigenvalues inside C-blocks. Each sum vanishes, so repeat the count in each block. Row or column shifts now supply the permutation.

CHECKED by hand. Each determinant contributes \(\omega^{m\sum_s s}=1\) besides the overall phase to power \(N\). For \(m=4\) replace every block by two copies each of a pair of opposite roots, alternating the real and imaginary pairs between rows. All traces meet the extrema with uniform marginals, yet the grid fails.

## Limits

[Eq. 5.42](https://arxiv.org/pdf/2612.35678v1#page=30) sums twists over a conjugacy class and pins both dual bosons modulo \(2\pi\) times the weight lattice at the two cup-product sites. CHECKED the local phase vanishes since permutations preserve roots and roots pair integrally with weights. ARGUED only at mean field that the dressed cut has zero tension. I did not verify a fluctuating defect expectation or the full duality.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed as a direct SU(2) route. A pair realizing both independent order-two shifts needs an orbit of four joint eigenpairs. Even at rank four the added mixed potential is absent from the Wilson weight. No uniform estimate follows.
