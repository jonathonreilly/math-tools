---
name: Positive quadrature transfer for spherical sign bounds
does: Turn a continuous bilinear bound into a finite matrix while retaining an explicit fraction of the vector score.
use_when: Discretizing a sphere must preserve a supremum over arbitrary sign assignments.
kind: comparison
field: Bell inequalities and approximation
status: proved
checked: CHECKED positivity, exact degrees, antipodal folding and the first multiplier by hand.
source: https://hexagonmath.org/2612.08251v1 §7 A finite integer inequality, positive transfer
found: 2026-12-26
---

## Statement

PROVED. On the probability sphere $S^2$ let $k(t)=\sum_{l\text{ odd}\le11}(2l+1)\lambda_l P_l(t)$ with real $\lambda_1=1$ and Legendre polynomials $P_l(1)=1$. Suppose the bilinear integral with kernel $k(x\cdot y)$ has absolute value at most $\Lambda$ whenever both real inputs have modulus at most one. For even $N\ge8$ put
$$F(t)=\sum_{j<N}(2j+1)(N-j)P_j(t),\quad Z=\sum_{j<N}(2j+1)(N-j)^2,\quad
 b_l=\frac1{2Z}\int_{-1}^1 F(t)^2P_l(t)\,dt.$$
Use the positive heights of the $N$-point Gauss–Legendre rule and $2N$ evenly spaced azimuths. Let $u_i$ be the $N^2$ resulting unit vectors, $\omega_i$ the product probability weights doubled after dropping negative heights. Set
$$M_{ij}=\omega_i\omega_j\sum_{l\text{ odd}\le11}(2l+1)\lambda_l b_l^2 P_l(u_i\cdot u_j).$$
Then $\max_{a_i,b_j'=\pm1}|a^t M b'|\le\Lambda$, and $\sum M_{ij}u_i\cdot u_j=(1-3/(N^2+N+1))^2$.

## Why it works

CHECKED. Extend signs oddly to the full grid with weights $q_i$. Longitude averaging followed by height quadrature is exact through degree $2N-1$. Thus $\sum q_i a_i F(x\cdot u_i)^2/Z$ stays in $[-1,1]$ since the unsigned sum is one. Applying this on both sides gives the two multipliers by the spherical addition theorem. Oddness permits folding. The vector score is exact by degree 12 and selects $b_1^2$. For $v_j=(N-j)_+$ the Legendre recurrence gives $Z(1-b_1)=\sum(j+1)(v_j-v_{j+1})^2=N(N+1)/2$, and $Z=N(N+1)(N^2+N+1)/6$.

## Limits

This is a transfer lemma. The paper's continuous bound uses constrained moments, latitude comparisons and extensive interval checks. Its integer rounding needs a separate error allowance. I did not replay these and do not certify the reported visibility.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED try positive band-limited kernels on SU(2), replacing Legendre polynomials by characters with Haar quadrature. First kill test is a per-link $O(N^{-2})$ loss paid on $O(D^4)$ links. This fails at fixed $N$ unless cancelled before summation. See the finite-mode test in coverage.
- Exact order-three Grothendieck constant (2026-12-26) — PROVED finite transfer for lower bounds. A proposed improvement must exceed the explicit multiplier loss and any rounding error.
