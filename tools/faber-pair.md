---
name: Ordered singular-vector tests for the numerical range
does: Bound a matrix-valued functional calculus by twice its uniform norm on the numerical range.
use_when: A nonnormal operator occurs inside a polynomial with noncommuting coefficient matrices.
kind: bound
field: Operator theory
status: proved
checked: Codex rederived the Fourier weights, both product tests and the positive block inequality by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-direct-proof-of-the-complete-Crouzeix-inequality-September-26-2026/paper.pdf §§2–4 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-complete-Crouzeix-theorem-September-23-2026/paper.pdf §§3–6
found: 2026-12-22
---

## Statement

**PROVED** (direct paper for matrices, companion §6 for Hilbert space). For a bounded operator \(A\) on a nonzero complex Hilbert space put \(K=\overline{\{\langle x,Ax\rangle:\|x\|=1\}}\). For every finite \(m\) and every \(M_m(\mathbb C)\)-valued \(F\) holomorphic near \(K\),
\[
  \|F[A]\|\le 2\max_{z\in K}\|F(z)\|,\qquad
  F[A]=\sum_{ij}F_{ij}(A)\otimes E_{ij}.
\]
Use holomorphic functional calculus entrywise. The constant is universal and sharp.

**PROVED** (direct §2, useful separately). Take a bounded convex domain with regular analytic Jordan boundary. Let \(h\) map the exterior disk conformally onto its exterior, with a simple pole at infinity and a univalent collar across the circle. Expand
\[
 \frac{\lambda h'(\lambda)}{h(\lambda)-z}=\sum_{k\ge0}b_k(z)\lambda^{-k}.
\]
For \(G=\sum b_k C_k\) a finite polynomial, writing \(|\cdot|_2\) for the unnormalized Hilbert–Schmidt norm and integrating with probability angular measure,
\[
 \sum_k|C_k|_2^2\le\int |G(h)|_2^2\le |C_0|_2^2+2\sum_{k>0}|C_k|_2^2.
\]

## Why it works

**CHECKED** by hand. Subtract \(\lambda/(\lambda-\mu)\) from the generating fraction at \(z=h(\mu)\). The difference \(s\) is the logarithmic derivative \(\lambda\partial_\lambda\log((h(\lambda)-h(\mu))/(\lambda-\mu))\), with strictly negative frequencies in each variable by regularity at both infinities. On the two circles \(1+2\Re s\) is nonnegative by the supporting normal \(\lambda h'\), and both marginals are 1. Integrating against it sends \(\sum_{k>0}C_k\lambda^k\) to the negative part of \(G(h(\mu))\). Jensen and orthogonality give the two bounds. No symmetry of the kernel is required.

For finite \(A\) strictly inside in numerical range, replace \(z\) by \(A\) in the fraction to get \(R\). Congruence by \(hI-A\) makes \(R+R^*\ge0\) the supporting-line inequality. Normalize \(\sup_{\partial\Omega}\|F\|\le1\) for a polynomial and use a unit singular pair \(F[A]x=\gamma y,\ F[A]^*y=\gamma x\), \(\gamma=\|F[A]\|>0\). Write the coefficient slices of \(x,y\) as columns of \(X,Y\). Compress \(R\) to
\(P=X^*RX,\ Q=Y^*RY,\ M=Y^*RX,\ L=X^*RY\).
Set \(a^2=\sum_{k\ge0}|M_k|_2^2\) using the coefficients of \(\lambda^{-k}\). The cross functional \(y^*G[A]x\) pairs entries bilinearly with \(M_k\), so its coefficient norm is \(a>0\).

Test that functional on **both** \(FG\) and \(GF\). These give \(\gamma x^*G[A]x\) and \(\gamma y^*G[A]y\). Each product has boundary Hilbert–Schmidt norm bounded by that of \(G\). Apply the lower coefficient bound to the product and the upper one to \(G\). Dualizing gives
\(|P_0|_2^2+\frac12\sum_{k>0}|P_k|_2^2\le a^2/\gamma^2\)
and likewise for \(Q\). Parseval multiplies these exact sums by four for \(P+P^*,Q+Q^*\). Meanwhile \(M+L^*\) retains all of \(M\), doubling \(M_0\). For the positive compressed block \(\Delta\) of \(R+R^*\), \(\operatorname{tr}(\Delta J\Delta J)\ge0\) with \(J=\operatorname{diag}(I,-I)\) because it is the squared Hilbert–Schmidt norm of \(\Delta^{1/2}J\Delta^{1/2}\). Thus \(2a^2\le8a^2/\gamma^2\).

## Limits

**PROVED** by the papers using analytic outer approximation, compression to finite spans of orbit segments for polynomials, then holomorphic approximation. **CITED** here for the boundary and approximation machinery, which I did not fully audit. **CHECKED** sharpness on \(A=2E_{12},F(z)=z\), with numerical radius one. Spectral radius cannot replace numerical range, even here.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed for the bare transfer.** On a positive self-adjoint transfer restricted off the vacuum, the spectral theorem already gives constant one. For a nonnormal auxiliary evolution test whether its numerical range still touches 1 after centering. If so powers get no uniform decay from this estimate. Even strict contraction would require a separate multiplicity estimate for pressure.
- **ARGUED — multivariable spectral sets (2026-12-22), untested.** For a proposed commuting-tuple analogue first seek a positive boundary kernel with both marginals fixed. A scalar harmonic extension alone does not supply the ordered tests.
