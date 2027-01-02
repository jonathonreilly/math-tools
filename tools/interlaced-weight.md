---
name: Interlacing bound for independent circular weights
does: Bound a Vandermonde integral with two unrelated input densities by one Toeplitz determinant.
use_when: The interaction is the first power of circular distance products and one weight is normalized.
kind: bound
field: Log gases and Toeplitz determinants
status: proved
checked: CHECKED by Codex by the collision factorization, quantile substitution and constant calibration
source: https://hexagonmath.org/2612.09489v1 §S1 (S1.1) p. 1, Lemmas S2.3–S2.4 and Proposition S2.5 pp. 4–5
found: 2026-12-29
---

## Statement

PROVED. On \([0,2\pi)\) with Lebesgue measure let \(p\ge0\) be a probability density and \(\nu\ge0\) integrable, independently chosen. For integer \(N\ge1\), \(V(x)=\prod_{i<j}|e^{ix_i}-e^{ix_j}|\), \(D_N=\det(\widehat\nu(j-k))_{0\le j,k<N}\) using Fourier coefficients normalized by \(2\pi\),
\[
 \int V(x)\prod_i\sqrt{\nu(x_i)p(x_i)}\,d^Nx
 \le (2\pi)^{N/2}\frac{\Gamma(1+N/2)}{\Gamma(3/2)^N}\sqrt{D_N}.
\]

## Why it works

Push uniform probability to p by increasing quantile T. Set \(\Phi(v)=V(Tv)\prod_i\sqrt{\nu(Tv_i)/p(Tv_i)}\). Its uniform mean is the left side. Its second moment is at most \((2\pi)^N N!D_N\) by expanding the Vandermonde determinants, losing any mass where p vanishes.

Square the mean and sort the combined 2N variables. Summing over N-subsets collapses the two Vandermondes to \(2^N\) times the odd/even split. Indeed under \(-\cot(x/2)\) the common factors cancel. In the resulting ordered polynomial setting any same-parity pair equal cancels the split terms by swapping those positions. The degrees match, and adjacent equal pairs determine the factor. Now put \(\Theta=\Phi/V\) and bound the product of the two interlacing \(\Theta\)'s by their mean square. For fixed u, integrating V over one point per circular gap gives a constant times \(V(u)\) by integrating each column of the centered exponential determinant. Thus the bound reduces to the second moment with a universal multiplier. Uniform p and constant \(\nu=1\) give equality, fixing the multiplier by the CITED circular integral.

## Limits

The exponent of V is essential. The full independent-weight conjecture at exponent \(2\gamma\) remains open in this paper for general \(N\ge4\) outside specific ranges. No check of the three-particle interval certificate.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. The ordered, unpinned eigenangles and single Vandermonde power must be justified before using this in a holonomy integral. The SU(2) determinant constraint and squared Weyl factor already fail that literal test.
