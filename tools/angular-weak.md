---
name: Angular mass test for normalized Riesz vectors
does: Detect dimension growth of a weak endpoint even when the multiplier vector is an isometry.
use_when: A vector singular kernel has critical radial homogeneity and controlled angular square sum.
kind: counterexample
field: Harmonic analysis
status: proved
checked: Codex integrated the level set and checked the distinct-index collision bound.
source: https://hexagonmath.org/2612.07585v1 §§1–3, kernel test and coordinate products
found: 2026-12-28
---

## Statement

PROVED — For integers $d\ge2$, $1\le k\le d$, let $P_j$ be a finite family of real spherical harmonics of degree $k$, $F=(\sum_j |P_j|^2)^{1/2}$ and $\nu$ uniform probability on the sphere. Use the kernels
$$K_j(x)=\frac{\Gamma((d+k)/2)}{\pi^{d/2}\Gamma(k/2)} |x|^{-d}P_j(x/|x|).$$
For the Euclidean length of the principal values, of common-radius truncations maximized over radius, or of separately maximized truncations, the weak $(1,1)$ constant on smooth compactly supported inputs is at least
$$D_{d,k}\int Fd\nu,\qquad D_{d,k}=\frac{2\Gamma((d+k)/2)}{d\Gamma(d/2)\Gamma(k/2)}.$$
A full orthogonal basis of squared norm $1/\dim\mathcal H_k$ has $F=1$, gives a principal-value $L^2$ isometry and forces growth of order at least $d^{k/2-1}$ for fixed $k\ge3$.

## Why it works

CHECKED — A nonnegative smooth unit-mass approximate identity supported inside $|x|/2$ for each fixed nonzero observation point gives the physical kernel in the limit even with that common truncation. Fatou and the radial volume integral give exactly the displayed factor. Rotation invariance and unit total squared mass give $F=1$ for the basis. For the ordered distinct-coordinate monomials $F^2$ is the no-collision probability for $k$ draws with probabilities $\omega_i^2$. Thus $1\ge F\ge F^2\ge1-\binom{k}2\sum_i\omega_i^4$. Integrating gives a factor at least $1-3\binom{k}2/(d+2)$.

## Limits

A lower test, with no matching upper bound here. For $k=2$ the basis gives only one. Ordered monomials include $k!$ repetitions. I did not check the strong-norm extension or Lean files.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. For dimension-uniform singular integral estimates on an auxiliary field space, the mollified point source is a cheap falsifier. Growth in auxiliary dimension alone does not imply growth for a fixed four-dimensional lattice observable.
- Weak endpoint for the second-order Riesz vector — The paper leaves this question open. The point-source test saturates at a constant, so a growing lower example needs a different input.
