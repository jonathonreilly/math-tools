---
name: Saturating a radial stress multiplier outside a cavity
does: Bound the interior field energy from a one-sided tensile bound and exterior material volume.
use_when: A divergence-free total stress has an indefinite quadratic field term and unknown support geometry.
kind: bound
field: Continuum mechanics
status: proved
checked: CHECKED eigenvalues of the radial test and rearrangement constant (assistant)
source: https://mathpreprints.org/VVMRH.XWHQR/v2.pdf Theorem 4(a), (3.15)–(3.17), and Lemma 1
found: 2026-12-26
---

## Statement

PROVED. On $\mathbb R^3$ take $R,\mu_0>0$, $p\ge0$ integrable, $B\in L^2$ divergence-free and curl-free inside $B_R$ (divergence-free globally), and a symmetric integrable stress $\sigma$ supported in a bounded measurable exterior set of volume $V_s$, with $\sigma\le\sigma_T I$, $\sigma_T\ge0$. Suppose
$$\operatorname{div}\left(\sigma-pI+(B\otimes B-|B|^2I/2)/\mu_0\right)=0$$
distributionally. For $V=4\pi R^3/3$,
$$\frac{|B(0)|^2}{2\mu_0}+3V^{-1}\int_{B_R}p\le3\sigma_T\left[(1+V_s/V)^{2/3}-1\right].$$

## Why it works

CHECKED. Test against $g(r)\hat r$. The derivative eigenvalues are $g',g/r,g/r$ so the negative Maxwell contribution is nonnegative for every direction exactly when $0\le g'\le2g/r$. Use $g=\min(r,R)$ by cutoff and smoothing. Inside, use harmonic mean value and Jensen. Outside only tangential stress contributes, at most $2R\sigma_T/r$. Its integral is largest on the nearest shell, out to $R(1+V_s/V)^{1/3}$. Integrating $4\pi r^2dr$ gives the factor three after division by $V$.

## Limits

This is a mathematical static upper bound. It gives no realizability or safety guarantee. I did not check the dynamic, stellar or simulation claims. The signs rely on three dimensions and the stated stress law.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Failed for direct use with the classical four-dimensional Yang–Mills stress. Its trace vanishes, so the dilation inside the ball yields zero bulk energy. A quantum trace anomaly would need a new sign estimate.
