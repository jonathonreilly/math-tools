---
name: Measuring cone contacts in centre and log slope
does: Bounds a family of sliding cones by the volume of its contact set with the sharp dimensional factor.
use_when: The Laplacian has a sign only at large gradients and contact radii may span many scales.
kind: bound
field: Elliptic PDE
status: proved
checked: CHECKED here for smooth functions, determinant and integration, without replaying the viscosity approximation
source: https://arxiv.org/pdf/2612.41436v1 §3, Lemma 3.6, pp. 11–17, equations (3.9)–(3.29)
found: 2026-12-26
---

## Statement

PROVED. In \(\mathbf R^n,\ n\ge2\), write \(B_r\) for the open ball about zero. Let \(v:B_4\to[-\infty,\infty)\) be upper semicontinuous, bounded above and finite somewhere on \(B_1\). For some \(L\ge0\), every upper \(C^2\) test \(P\) touching at a finite point with \(|\nabla P|>L\) satisfies \(\Delta P\ge0\). For a compact parameter set \(K\subset B_3\times\mathbf R\), at each \((z,\log\lambda)\in K\) require \(\lambda>L\) and that all maximizers of \(v(x)-\lambda|x-z|\) on \(\overline B_3\) be interior and different from \(z\). Write \(\Gamma\) for their union. Then
\[
 |K|_{n+1}\le (n-1)|\Gamma|_n/n.
\]
The exclusion of \(z\) says the upper secant slope there exceeds \(\lambda\).

## Why it works

CHECKED smooth case. At contact put \(e=\nabla v/|\nabla v|,\ H=D^2v,\ \sigma=|x-z|/\lambda\). Then \(I-ee^T-\sigma H\ge0\). Invert the parametrization by \((x,\sigma)\mapsto(x-\sigma\nabla v,\log|\nabla v|)\). Expanding the bordered determinant along the \(\sigma\) column in a frame starting with \(e\) gives absolute Jacobian \(\det(I-ee^T-\sigma H)/\sigma\). With \(a=-e^THe\ge0\), the other diagonal entries sum to at most \(n-1-\sigma a\). Hadamard and AM–GM give \(a(1-\sigma a/(n-1))^{n-1}\). This is zero if \(a=0\), otherwise its integral from zero to \((n-1)/a\) is \((n-1)/n\). Apply the area formula. Log slope cancels the gradient size exactly.

## Limits

PROVED in the paper via sup-convolution, transporting upper tests to maximizing points, and an area formula on the contact set. Boundary maximizers or cone tips invalidate the map. I have not verified all nonsmooth limiting steps or global nodal estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A pressure as a function of sources can be convex by itself, but the difference of two pressures has no known large-gradient trace sign. Test the difference Hessian before counting contacts.
- Landis conjecture (2026-12-26) — ARGUED, test a modified logarithmic amplitude for the upper-test condition. A bare logarithm can have a negative Laplacian at arbitrarily large gradients.
