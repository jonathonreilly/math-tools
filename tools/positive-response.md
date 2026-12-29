---
name: Restoring a constant mode to order resolvent pairings
does: Turns a zero-mean gradient comparison into a monotone scalar quantity without uniform derivative bounds.
use_when: Forward and adjoint responses become positive after restoration of the same missing mean.
kind: comparison
field: Singular stochastic evolution
status: proved
checked: CHECKED by Codex — checked the linear subtraction and dense-span passage.
source: https://hexagonmath.org/2612.09626v1 §§8–11, height mean and viscosity limit
found: 2026-12-28
---

## Statement

PROVED (abstracted from the final comparison). Let $V$ be a real Hilbert space compactly embedded in $\mathcal H$. Suppose $R_\nu:V^*\to V$, $0<\nu\le1$, are uniformly bounded linear maps. For inputs $p$ and tests $q$ from two sets with separately dense linear spans in $V^*$, assume for $\nu<\omega$
$$\langle q,(R_\nu-R_\omega)p\rangle=(\omega-\nu)\mathbb E\int_X b_{\nu,q}\,a_{\omega,p}\,dx.$$
On a space $X$ of volume $L>0$ finite, both real gradients are square integrable for each parameter, have spatial mean zero almost surely, and are at least $-1/L$. Then $\langle q,R_\nu p\rangle-\nu/L$ increases as $\nu$ decreases on these sets. For every fixed input the maps converge weakly in $V$ and strongly in $\mathcal H$.

## Why it works

CHECKED. Complete the integrand to $(1/L+b)(1/L+a)$. The spatial integral gains exactly $1/L$. This proves the sign and uniform boundedness gives limits. Extend by linearity then approximation, using the operator bound, and use compactness to identify the strong limit. No common bound on the products near zero is required.

PROVED in the paper. Restore the spatial mean of the height as an extra coordinate. Order preservation gives nonnegative derivatives of this augmented observable. Reverse the sign in the adjoint test before forming the product.

## Limits

The comparison identity and the two order cones are substantive. The paper treats stationary fractional Burgers for $1/2<\theta<3/4$ with matched noise and viscosity and $n\nu_n^2\to\infty$ for selection. I did not verify all approximation errors or semigroup compactness. Monotonicity supplies no positive decay rate.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Try a normalized transfer-kernel response with the vacuum term restored on both sides. First check the mixed difference identity including the moving vacuum and the constant it costs. Reject if the correction grows with the number of links. No such identity shown for the Wilson coupling.
