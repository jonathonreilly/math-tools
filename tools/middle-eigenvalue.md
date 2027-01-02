---
name: Paired Jacobi inequalities for a harmonic Hessian
does: Convert a signature constraint outside a ball into polynomial Hessian growth.
use_when: A log determinant controls only a product and a small middle eigenvalue could hide growth.
kind: rigidity
field: Elliptic equations
status: proved
checked: Codex checked the two weighted square estimates, contact argument and growth conversion by hand.
source: https://arxiv.org/pdf/2612.36527v1 §2 pp. 4–8, Lemma 2.1 and Proposition 2.3, §3 Proposition 3.1
found: 2026-12-28
---

## Statement

PROVED. Let \(u\) be harmonic on a domain of \(\mathbb R^3\) with Hessian eigenvalues \(a\ge b>0>-c\), \(c=a+b\). Distributionally
\[
 \Delta b^{1/3}\le0,\qquad \Delta(\log c-2\log b)\ge0.
\]
If the domain contains the exterior of a ball, then \(|D^2u(x)|\le C|x|^N\) for large \(|x|\) for some \(C,N\). Change sign for the opposite nonsingular signature. For an entire harmonic function, bounded determinant zero set implies quadraticity.

## Why it works

CHECKED at a diagonal simple point, \(\Delta\lambda_i=2\sum_{j\ne i,k}u_{ijk}^2/(\lambda_i-\lambda_j)\). Split \(u_{233}=-u_{222}-u_{112}\) by weighted Cauchy with denominators \(3b,a-b\) adding to \(b+c\). This leaves
\[
 -b^2\Delta\log b\ge u_{222}^2/3+c\,u_{122}^2/(a-b)+a\,u_{223}^2/(b+c).
\]
Splitting \(u_{333}=-u_{113}-u_{223}\) with denominators \(a+c,b\) adding to \(2c\) gives \(\Delta\log c\ge-2u_{223}^2/[b(b+c)]\ge(2b/a)\Delta\log b\). At \(a=b\) a lower test for \(b^{1/3}\) touches every positive Rayleigh branch after cubing. Thus \(u_{11k}=u_{22k},u_{12k}=0\). Symmetry leaves \(u_{113}=u_{223}=d,u_{333}=-2d\) and permutations. Then \(\Delta\log c=-|\nabla\log c|^2/3\). Compare to \((c/2)^{1/3}\) from below. An upper test \(\psi\) for the second function gives the lower test \((ce^{-\psi})^{1/6}\) and touches \(2\log2-\log c\) from above.

CITED superharmonicity of \(w=\log(abc)\). Comparison with the exterior fundamental solution gives \(b\gtrsim |x|^{-3}\). Spherical means of \(b^{1/3},w\) are bounded above, so the annular mean of \(|w|\) is \(O(\log R)\). Use \(2(\log c-2\log b)=w-5\log b+\log(c/a)\) and the submean inequality to get \(c\le CR^N b^2\). Take the \(1/6\) power and apply the local subharmonic \(L^{1/6}\) estimate to \(|D^2u|\). Entire harmonic derivative bounds now force a polynomial. Fatou applied to \(w/\log R\), bounded below at infinity, forces determinant degree zero. CITED Gleason–Wolff for the last rigidity step.

## Limits

Trace zero and third-derivative symmetry are essential. The determinant must stay nonzero throughout the exterior for this argument. I did not check the separate identically singular case.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Three colour coordinates alone do not give a harmonic Hessian or its symmetric derivative tensor.
