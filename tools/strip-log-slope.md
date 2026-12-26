---
name: Boundary slope from midline zeros in a strip
does: Trap the derivative of negative log modulus between a midpoint value and its hyperbolic tangent.
use_when: Ratios of transfer eigenvalues have unit edge modulus and all zeros on the middle line.
kind: comparison
field: Complex analysis of transfer matrices
status: proved
checked: Codex checked Green normalization, harmonic remainder and cubic error
source: https://hexagonmath.org/2612.08033v1 §3.2 Limits of eigenvalues, proposition and proof of the energy theorem
found: 2026-12-26
---

## Statement

**PROVED** (limiting analytic step). Let \(r\not\equiv0\) be holomorphic and bounded by one on \(0<\Re z<1\). Assume \(g=-\log|r|\) extends continuously as zero to every finite edge point and all zeros lie at \(1/2+iy_k\), counted with multiplicity. Write \(p_k=\mathrm{sech}(\pi y_k)\). There is \(A\ge0\) with
\[
 g(x)=A\sin\pi x+\sum_k\operatorname{artanh}(p_k\sin\pi x),\quad
 \tanh D\le g'(0)/\pi=A+\sum_kp_k\le D,\qquad D=g(1/2).
\]
The derivative is inward along the real axis. Infinite \(D\) is allowed. For finite \(D\), \(0\le D-g'(0)/\pi\le D^3/3\).

## Why it works

**CITED** Riesz decomposition and the representation of positive harmonic functions in the half-plane. **CHECKED** At \(x+iy\) the Green term is \(\operatorname{artanh}(\sin(\pi x)/\cosh(\pi(y-y_k)))\). Near its pole the singularity is \(-\log|z-z_k|\) with coefficient one. The map \(e^{i\pi z}\) leaves only the two ends for the harmonic remainder, giving nonnegative multiples of \(e^{\pm\pi y}\sin(\pi x)\). Finiteness off the midline implies summability, allowing differentiation. Use subadditivity of tanh, then integrate \(\tanh^2 t\le t^2\).

## Limits

The source gets the zero location through a two-row inversion estimate and odd reflection, then passes to a subsequence. I checked the limiting implication, not all finite-ring spectral assertions. Interior convergence by itself cannot justify convergence of boundary derivatives.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). An anisotropy parameter would need common eigenvectors and an inversion identity. First test commutation for two anisotropies. No such input established. Even the comparison allows arbitrarily small positive energies.
