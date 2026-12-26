---
name: Rounding powers of a spectrally small integer filter
does: Turns a strict multiplier bound on the uncentered spectrum into an exact finite integer recurrence.
use_when: An integer field has a true spectral hole, but small mean-square residuals could hide rare errors.
kind: rigidity
field: Stationary random fields
status: proved
checked: CHECKED by Codex by Fourier norm control and removing the auxiliary power via positivity.
source: https://hexagonmath.org/2612.08192v1, The universal annihilator ideal, Common integer annihilator, and appendix Common existence and the all-stationary ideal
found: 2026-12-26
---

## Statement

PROVED. Let $X$ be a stationary integer-valued field on $\mathbb Z^2$ bounded almost surely by a deterministic finite $B$. Let $\nu$ be the uncentered spectral measure (add $|E X_0|^2\delta_1$ to the covariance spectrum). If an integer Laurent polynomial $H$ satisfies $\sup_{\mathrm{supp}\nu}|H|<1$, then $\sum_s H_s X_{v+s}=0$ simultaneously for every $v$ almost surely.

For each $\kappa>0$, there is a single nonzero such $H$, vanishing at $(1,1)$, for every finite $B$ and every such field whose centered spectrum misses the open ball of angular radius $\kappa$ about zero.

## Why it works

CHECKED. Choose a smooth cutoff $\chi=1$ on the support and supported where $|H|<\rho<1$. Cauchy–Schwarz with the summable weights $(1+|k|^2)^{-2}$ bounds the Fourier absolute sum by a constant times the Sobolev norm of order two, hence $\|\chi H^l\|_W=O(l^2\rho^{l-2})$. The spectral isometry equates this convolution almost surely to the integer $H^l(T)X$. For $B\|\chi H^l\|_W<1$ it vanishes, so $\int|H|^{2l}d\nu=0$ and already $H$ vanishes on the support. Use countably many sites.

PROVED for existence place a small angular square inside the hole. On one axis polynomials $((1+z)/2)^m r(z)$ with $\deg r$ a small fixed fraction of $m$ give a positive proportion of near-one eigenvalues for the arc Gram matrix $A$. Thus $I-A\otimes A$ has determinant at most $\exp(-c n^3)$ at degree $n$. CITED Minkowski gives integer coefficients exponentially small in exterior $L^2$ norm, and an arc derivative bound costs only $O(n^2)$ to reach the supremum. Multiply by $x-1$ to remove the mean.

## Limits

The rounded quantities must use the original integer samples. A spectral density missing a ball is insufficient if singular mass remains. I did not replay the supplied Lean evidence, the exact width search or the arc restriction estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct transfer. A Hamiltonian energy gap does not imply an open hole in the lattice Fourier spectrum of a stationary Euclidean observable. Even $C(n)=r^{|n|}$ for $0<r<1$ has strictly positive Fourier density. This kills the proposed identification.
