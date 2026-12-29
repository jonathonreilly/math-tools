---
name: Matching a thermal time grid by changing a distant Jacobi bond
does: Two distinct finite chains can have identical endpoint thermal correlators on a prescribed grid and factorially small discrepancies off it.
use_when: Positive spectral examples need realization by a local Hamiltonian rather than arbitrary quadrature.
kind: counterexample
field: Inverse spectral theory
status: proved
checked: CHECKED by Codex by closed-walk length, Chebyshev identity and the first unmatched coefficient
source: https://doi.org/10.5281/zenodo.25655908 §3.2 pp. 8–9, definitions in §1.1 p. 2
found: 2026-12-26
---

## Statement

PROVED. For even n≥4 take two symmetric tridiagonal matrices of size n+2, diagonal zero, adjacent entries in (0,1], agreeing except for distinct last bonds. Let ν_i be their first-coordinate spectral probability measures. Map u to x=4n arsinh(u/(4n)), reweight by cosh(x/2), and divide by the resulting mass Z_i to obtain μ_i. The two μ_i are distinct, even, supported on [−2,2] and individually realizable by zero-diagonal Jacobi matrices with positive bonds. Their thermal functions
\[
 F_i(h)=\int \frac{\cosh((1/2-h)x)}{\cosh(x/2)}\,d\mu_i
\]
agree at h=1/2−j/(2n), j=0,…,n and the reflected times. Uniformly on [0,1] the difference in absolute value is at most 2/((2n+2)!(1−1/(4n²))).

## Why it works

CHECKED. A closed walk from site one cannot see the last bond before 2n+2 steps, and at that length the unique shortest visit contributes a strictly different product. Row sums bound the spectrum. The thermal numerator on the grid becomes T_j(1+u²/(8n²)) where T_j is a Chebyshev polynomial. Degree ≤2n gives equality including Z at j=n. Invertibility of the transform preserves distinctness. Orthogonalize the monomials for each new measure. Multiplication by x is tridiagonal with positive adjacent entries and vanishing diagonal by symmetry.

For z=2n|1−2h| and v=u/(4n), expand cosh(z arsinh v)=Σ a_k v^{2k}. Its equation (1+v²)y″+vy′=z²y gives a₀=1 and a_{k+1}/a_k=(z²−4k²)/((2k+1)(2k+2)) until termination. For k≤n the numerator has absolute value ≤4n² and |v|≤1/(2n). The first missed term is ≤1/(2n+2)! and later ratios ≤1/(4n²). Use Z≥1.

## Limits

The reconstructed bonds need not agree near the observation site. The paper invokes the XX-chain endpoint representation via free fermions. I did not verify the large late-response numerical examples. Finite-grid indistinguishability alone gives no quantitative late-time separation.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Use as a test against reconstructing a gap from a short thermal table of one observable. It does not preserve the Wilson action, trace multiplicities or all channels. A proof using those additional constraints survives.
