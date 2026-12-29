---
name: Stress cancellation against best quadratic jets
does: Controls the differentiated product error of a signed smoother by a gradient scale times the local quadratic residual.
use_when: A crude commutator bound loses at a critical exponent despite a nearly polynomial field.
kind: bound
field: Stationary fluid equations
status: proved
checked: CHECKED by Codex by polarization, moment cancellation and a residual estimate. The one-sided transport bound and final global argument were not replayed.
source: https://arxiv.org/pdf/2612.41376 §§2–4, pp. 8 and 11–13, (2.6), (3.1)–(3.4)
found: 2026-12-26
---

## Statement

PROVED (smooth decaying case). Let \(u:\mathbb R^3\to\mathbb R^3\) be smooth, divergence free, tending to zero at infinity. Let \(G=(M|\nabla u|^{937/500})^{500/937}\), where \(M\) takes centered ball maximal averages. For any kernel write \(J_l(z)=l^{-3}J(z/l)\), \(l>0\). Normalize \(K=c(1+|z|^2)^{-6}\) to mass one. With divergence-free vector polynomials \(F\) of degree at most two, set
\[
 S_l(x)=\tfrac12\min_F \int K_l(z)|u(x+z)-F(z)|^2 dz .
\]
Take a smooth radial unit-mass bump \(\eta\) supported in the unit ball, three distinct \(0<r_i\le1\), and \(L=\sum_i c_i\eta_{r_i}\) with \(\sum_i c_i r_i^{2j}=\mathbf1_{j=0}\) for \(0\le j\le2\). Put \(w=L_l*u\), \(T=L_l*(u\otimes u)-w\otimes w\). Then
\[
 S_l\lesssim l^2 G^2,\quad |\nabla S_l|\lesssim S_l/l,\quad |\nabla T|\lesssim G\sqrt{S_l}.
\]
Constants depend on the fixed kernels, independently of scale. The last estimate is in the proof of (3.3).

## Why it works

CHECKED. Radial symmetry kills odd moments and the three Vandermonde equations give reproduction to degree four. Keep the positive fitting kernel separate. Sobolev–Poincaré and telescoping ball averages give root mean square oscillation from \(u(x)\) at radius \(r\) bounded by \(CrG(x)\) since the Sobolev exponent exceeds two. The constant competitor and summation over doubled balls give the first bound. Differentiating the fit in absolute coordinates leaves only \(\nabla K_l\), bounded by \(C K_l/l\), since the error is orthogonal to variations of the polynomial.

In \(\partial_j T\) integrate \((u(x+z)-w(x))^{\otimes2}\) against \(\partial_j L_l(-z)\). Write the difference as \(A+Z\), with \(A=F(z)-F(0)\). The root mean square on the ball of radius \(l\) of \(Z\) is \(O(\sqrt S)\) by the lower bound on \(K_l\) there and reproduction. That of \(A\) is \(O(lG)\). The pure \(A\otimes A\) term integrates to its derivative at zero, exactly zero. The other terms cost \(C(lG\sqrt S+S)/l\).

## Limits

The signed smoother cannot supply positivity for fitting. Constants can diverge if the radii coalesce. The separate material derivative argument in §4 exploits that gradients of harmonic cubics are allowable fitting polynomials. This estimate alone gives no dynamics.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. In a common transported frame try the same product subtraction on blocked curvature. Compare two shortest transports around a square. The mismatch acts by conjugation, so a commuting field loses it entirely. Reject if the resulting curvature commutator is only bounded by the original product at fine scales or requires an inverse mesh factor. No estimate of its sign or of the torus difference yet.
- Stationary Navier–Stokes Liouville problem with only finite Dirichlet energy (2026-12-26) — ARGUED open. Test whether the residual improves the summation over Bernoulli heights at the energy exponent. The paper uses additional integrability.
