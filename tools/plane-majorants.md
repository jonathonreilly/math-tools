---
name: Regularizing a positive Radon majorant
does: Convert an almost-everywhere inequality of affine plane integrals to an explicit norm comparison despite a singular dual witness.
use_when: A positive adjoint representation is available but its measure may live on the exceptional planes.
kind: comparison
field: Integral geometry
status: proved
checked: Codex checked monotone truncation, covariance of the smoothing and the dual bound.
source: https://arxiv.org/pdf/2612.37534v1 §§3–5, Theorems 3.8 and 5.1, pp. 15–17, 21–22
found: 2026-12-31
---

## Statement

PROVED. In $\mathbb R^n$, $1\le k<n$, let $Ru(H,t)$ integrate $u$ over $H+t$, $H$ an $(n-k)$-subspace, $t\in H^\perp$. Use invariant probability on directions and Lebesgue measure on offsets. For $1<p<\infty$, let $\phi,\psi\ge0$ be even $L^p$ functions with $\phi\ne0$ and $R\phi\le R\psi$ almost everywhere. Suppose $f\in L^{p'}$, $p'=p/(p-1)$, dominates $\phi^{p-1}$ and $\int fu=\int Ru\,d\mu$ for all even smooth compactly supported tests, with $f$ even and $\mu$ a locally finite positive Radon measure invariant under offset reversal. Then
$$\|\phi\|_p\le\frac{\|f\|_{p'}}{\|\phi\|_p^{p-1}}\|\psi\|_p.$$
The factor may be minimized by taking the infimum. For $f=\phi^{p-1}$ equality forces identical functions almost everywhere.

## Why it works

PROVED. Truncate the witness to $|t|\le m$. Its backprojection measures increase to $f\,dx$ by positivity and evenness, so their densities $f_m$ converge in $L^{p'}$ by domination. Average the truncated measures under small rotations $Q$ and translations $z$ using smooth probability kernels, radial for translations. This produces smooth compactly supported densities on planes by integrating over stabilizers and tangential translations.

CHECKED. The transformed offset is $Qt+P_{(QH)^\perp}z$. Hence the backprojection is the same average of $f_m(Q^{-1}(x-z))$, converging in norm by strong continuity. Integrate the almost-everywhere inequality against these densities and pass to the limit to get $\|\phi\|_p^p\le\int f\phi\le\int f\psi\le\|f\|_{p'}\|\psi\|_p$. Equality for the exact power uses strict Hölder equality.

## Limits

Direct integration against singular $\mu$ can read an exceptional plane. Nonzero witnesses force $p<n/(n-k)$ by Theorem 4.3, whose endpoint proof I did not check. Positivity is essential to the truncation.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. Translating one seam on a torus does not average it over all link environments. Check absolute continuity of the proposed averaged witness first.
- Busemann–Petty type comparison (2026-12-31). PROVED for the indicated affine data. A central-section version would need a smoothing that stays on central sections.
