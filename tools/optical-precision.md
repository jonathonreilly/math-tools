---
name: Optical sampling from a bidiagonal precision factor
does: Compile an interpolated Gaussian posterior into fixed squeezes and a ladder of addition gates.
use_when: A regular one-dimensional latent grid has a tridiagonal precision after assimilation.
kind: construction
field: Gaussian processes and optics
status: proved
checked: CHECKED by scan author by completing the square and propagating independent quadrature variances through the serial recurrence.
source: https://arxiv.org/pdf/2612.40474v1 §III Proposition 1 and Theorem 1 pp. 3–4, Appendices B–E pp. 10–11
found: 2026-12-26
---

## Statement

PROVED for the ideal interpolation model. Let $n\ge2$, $g\sim N(0,K)$, $K_{ij}=s^2\phi^{|i-j|}$, $s>0$, $0<\phi<1$. Observe $Y=Wg+\varepsilon$ with independent $N(0,\sigma^2I)$ noise, $\sigma>0$. Each row of $W$ uses at most two adjacent grid points. Set $Q=K^{-1}+\sigma^{-2}W^TW=LL^T$ with lower bidiagonal Cholesky factor having diagonal $d_i>0$, subdiagonal $\ell_i=L_{i,i-1}$, and solve $Q\beta=\sigma^{-2}W^TY$. On independent vacuum modes of position variance $1/2$, scale positions by $\sqrt2/d_i$. In descending order $i=n-1,\ldots,1$ add $-\ell_{i+1}/d_i$ times position $i+1$ into $i$. Shift each by $\beta_i$. Ideal simultaneous position readout has the exact posterior law. Apply any fixed test matrix $W_*$ to sample its latent predictions.

## Why it works

CHECKED. The prior quadratic form is $[g_1^2+\sum_{i>1}(g_i-\phi g_{i-1})^2/(1-\phi^2)]/s^2$. The likelihood adds only nearest-neighbor cross terms. Completing the square gives the displayed mean and precision. The gates perform $L^Tu=z$ for independent standard normals, so covariance is $L^{-T}L^{-1}$. The noiseless classical readout preserves cross-test correlations within a shot.

## Limits

Fresh modes are required across shots. This gives exactness only for the grid model. No check of optical hardware, cyclic-reduction depth or speedup. Extra test-mode noise in the alternative SUM readout changes the target.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Possible Gaussian control for a single temporal chain, untested. Cross-mode nonlinear interactions immediately destroy the independent bidiagonal solves. Free controls alone cannot distinguish nonabelian mass generation.
