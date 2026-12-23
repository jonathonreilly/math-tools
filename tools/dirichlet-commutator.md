---
name: Boundary cancellation for Fourier–Bessel multipliers
does: Gives weighted radial summability after two Green identities, without a boundary hypothesis on the forcing.
use_when: The multiplier is a square of a Dirichlet solution and the inverse needs two spatial derivatives.
kind: bound
field: Spectral PDE
status: proved
checked: Codex checked both boundary traces, the angular differentiation and radial tail exponents.
source: https://arxiv.org/pdf/2612.34163 Appendix N pp. 169–173 equations (1)–(4) and §2.3 p. 7
found: 2026-12-22
---

## Statement

PROVED — On the unit disk take normalized Dirichlet modes \(e_a\) with angular frequency \(\ell\in\mathbb Z\), radial number \(n\ge1\), frequency \(\lambda_a=j_{|\ell|,n}\), \(\mu_a=\sqrt{1+\lambda_a^2}\). Let \(V\in C^{M+4}(\bar D;\mathbb C)\), \(M\ge0\) integral, \(V=\partial_\nu V=0\) on the boundary. With \([x]=1+|x|\),
\[
|\langle e_a,V e_b\rangle|\le C_M\|V\|_{C^{M+4}}[\ell-\ell']^{-M}
\min\left(1,\frac{\min(\mu_a^2,\mu_b^2)}{(\lambda_a^2-\lambda_b^2)^2}\right)
\]
using 1 at coincidence. The absolute row and column sums with weights \([\ell-\ell']^r[n-n']^\beta(\mu_a/\mu_b)^\sigma\) are bounded by a constant times the same norm for \(r\ge0,\ 0\le\beta<1,\ |\sigma|+\beta<3,\ M>r+\beta+1\).

## Why it works

CHECKED — Angular differentiations commute with the boundary conditions. For each resulting multiplier \(W\), both \(We_b\) and \([-\Delta,W]e_b\) have zero trace. The latter boundary value is \(-2\partial_\nu W\partial_\nu e_b\). Two integrations by parts gain the squared spectral difference. The double commutator has order two, so the eigenfunction Hessian estimate costs \(C\mu_b^2\). Adjoint symmetry gives the smaller numerator.

Interlacing and uniform spacing give \(|n-n'|\le|\ell-\ell'|+C|\lambda_a-\lambda_b|\). Comparable radii then cost a summable tail of exponent \(\beta-2\). At separated radii the bound is smaller-radius squared over larger-radius fourth power, giving the condition \(|\sigma|+\beta<3\) on the infinite tail.

## Limits

Vanishing of \(V\) alone does not kill the boundary term. For \(V=3v^2\), zero Dirichlet data for \(v\) give both conditions. No claim for arbitrary higher commutators. I did not check every weighted matrix estimate in the appendices.

## Tried on

- Yang–Mills (2026-12-22) — No evident direct use on a periodic lattice. A boundary introduced by a cut would need this double vanishing for the actual multiplier. Check its first normal derivative before attempting a weighted sum.
