---
name: Shortening rows by enlarging a positive intermediate sum
does: Close an energy recursion with a power loss as small as desired by returning twice to the dual variables.
use_when: A completed sum is controlled but undoing a power-factor convolution leaves an uncontrolled long tail.
kind: multiscale
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the scale and derivative recursion and sixth-power amplification. The cubic theta transformation and Poisson kernel bounds were not rebuilt.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-October-5-2026/paper2.pdf (§4 transfer and induction, §6 double Poisson step https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-October-5-2026/build/paper2.tex#L2217-L2259) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-October-5-2026/build/paper2.tex#L1469-L1610
found: 2026-12-26
---

## Statement

**PROVED** Here is the induction in abstract form. Let \(D\ge2,\ C_0\ge1,\ \kappa>0,\ H,X,F\ge1,\ \Sigma=XF\le D^{C_0},\ H/\Sigma\le D^{-\kappa}\). Let \(E(H,X,F;W)\ge0\) be a family of energies with smooth tests supported on a compact interval \(I=[u,v]\subset(0,\infty)\). Require uniformly over any auxiliary labels

1. \(E\lesssim_I HX\|W\|_\infty^2\).
2. For each \(\rho>0\), some finite \(J_0\) independent of \(I,D\) gives
\[
 E\lesssim D^\rho\big(\Sigma\|W\|_{C^{J_0}}^2+\sup_L E(H,L,F;W)\big)
\]
with \(L=X/n^3>1,\ n\in\mathbb Z_{\ge1},\ n>\min(X^{1/3},(X/H)^{2/3})\).
3. For each such \(L\), every integer \(m\ge0\) and every \(\rho>0\),
\[
 E(H,L,F;W)\lesssim D^\rho\Sigma\|W\|_{C^{4m+12}}^2
 (1+\sup E(H',X',F';U)/\Sigma').
\]
Here all new scales are at least 1, \(\Sigma'=X'F'\le L,\ H'\le HL/(\Sigma F),\ H'/\Sigma'\le H/\Sigma\), and \(U\) has \(C^m\)-norm at most 1 on support \([u/16,4v]\). Empty suprema cost zero. Constants may depend on fixed data, support, orders and losses, never on the scales.

Then \(E\lesssim D^\epsilon\Sigma\|W\|_{C^J}^2\) for every \(\epsilon>0\), with finite \(J=J(C_0,\kappa,\epsilon)\) for fixed family data.

## Why it works

The paper averages squared sextic twists of cubic Gauss coefficients. Möbius inversion undoes cube completion. Bound only the short part by reflected energy. On the rest the first Poisson transform gives a nonnegative quadratic sum, enlarged in range by \(\Sigma/(LF)\). The second transform returns the original coefficient family, with shorter rows because the Fourier cutoff is reciprocal to the enlarged range.

**CHECKED** A nonempty tail forces \(n^3>X^2/H^2\) since \(L>1\). Hence \(H'/H\le1/(n^3F^2)<(H/\Sigma)^2\le D^{-2\kappa}\). Induct on \(H\le D^{j\kappa}\) from \(j=0\) to \(\lceil C_0/\kappa\rceil\). Spend \(\epsilon/3\) each on reduction, transfer and the inductive estimate. The next order is \(\max(J_0,4m+12)\) with \(m\) the preceding order at loss \(\epsilon/3\). Enlarged supports remain fixed for this finite depth.

## Limits

No uniformity as \(\kappa\to0\). Enlargement before obtaining a nonnegative sum can destroy the inequality. In the application rows \(p^6\) agree with the desired twist except for omitted multiples of \(p\). A mean square of size \(D^{1+\epsilon}H_0\) with \(H_0=D^{1+\theta}\) divided among order \(H_0^{1/6}/\log H_0\) such rows costs exponent \(11/12+5\theta/12\) after taking square roots, apart from arbitrarily small losses. The omission costs \(O(D/H_0^{1/6})\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), conditional candidate. Enlarge a squared boundary amplitude after gluing, then seek a shorter representation range on transforming back. First test the one-link character transform. Without selection it is an isometry and a second pass restores the input. Any \(D^\epsilon\) multiplying the final defect still fails the cutoff test. A gain would need to absorb it.
