---
name: Periodize the linear Gaussian projection before summing errors
does: Turn borderline covariance decay into a uniform bound for every weighted sum.
use_when: A nonsummable leading term has a bounded spectral density after folding.
kind: bound
field: Probability and analytic number theory
status: proved
checked: CHECKED by Codex via Fourier orthogonality and the exponential covariance identity
source: https://hexagonmath.org/2612.09580v1 pp. 18–19, (10.3)–(10.6) and Lemma 10.2
found: 2026-12-28
---

## Statement

**PROVED** (criterion extracted with explicit normalization). Let centered complex \(Z_j=P_j+R_j\), indexed by integers, have all \(P\)'s orthogonal in \(L^2\) to all \(R\)'s. Suppose
\[
 E P_j\overline{P_k}=\int_{\mathbb R}e^{i(j-k)v}h(v)\,dv,\quad
 h\ge0,\quad\left\|\sum_{m\in\mathbb Z}h(\cdot+2\pi m)\right\|_\infty\le H,
 \quad |E R_j\overline{R_k}|\le C(1+|j-k|)^{-2}.
\]
Then for finite \(b\), \(E|\sum b_j Z_j|^2\le[2\pi H+C(2\zeta(2)-1)]\sum|b_j|^2\). An additional Hermitian covariance error with absolute row sums \(\le\eta\) adds at most \(\eta\) to the constant.

## Why it works

**CHECKED.** Integrate the squared trigonometric polynomial over one period and bound the residual by diagonals. To find \(P_j\), for a centered Gaussian linear form \(G_j\) project the centered exponential onto \(E(e^{G_j})G_j\) by differentiating the joint exponential moment. With \(\Gamma=E G_j\overline{G_k}\), the residual covariance is the product of the means (second conjugated) times \(e^\Gamma-1-\Gamma\). Uniform boundedness of means and \(|\Gamma|\lesssim(1+|j-k|)^{-1}\) suffice. For mixtures integrate with a summable majorant. This retains the phase of the leading term.

## Limits

A spectral atom breaks the bound. The conclusion gives no lower spectral edge. The arithmetic transfer and uniform integration errors were not rederived.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Open diagnostic. For a spatially smeared, centered Wilson observable at fixed physical time spacing, isolate the leading weak-field covariance, which may start at degree two. Reject if its folded density or the remaining row sum grows along the meshes. **CHECKED** A uniform bound alone fails as a gap test. The positive spectral mixture \(c_j=\int_0^1 2m e^{-m|j|}\,dm\) has support down to zero and \(\sum_{j\in\mathbb Z} c_j\le5\) since \(1/(e^m-1)\le1/m\).
- **ARGUED** Chowla-type cancellation for \(n^2+1\) (2026-12-28) — worked for the centered error in the paper. A bound on the surviving mean is still needed.
