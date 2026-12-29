---
name: Convexifying a half-order Riesz weight by averaging sections
does: Turn a distribution of transverse scales into a strict phase-space bound for the limiting count along one stretched axis.
use_when: Individual sections would need a concave spectral inequality but their rescalings have a common shape.
kind: bound
field: Dirichlet spectral geometry
status: proved
checked: Codex derived the Abel transform and checked the ellipsoid profile and endpoint strictness
source: https://mathpreprints.org/RXXLM.BXTWW/v1.pdf Lemma 4.1, Proposition 5.1 and Proposition 6.1, pp. 9–12
found: 2026-12-26
---

## Statement

PROVED. Take \(d\ge2\), \(V\subset\mathbb R^{d-1}\times\mathbb R\) nonempty bounded open, with compact smooth boundary and locally on one side. Almost every nonempty fiber \(V_y\) is a translate of \(r(y)K\) for fixed bounded open nonempty \(K\), measurable \(0<r\le1\). Suppose the pushforward of Lebesgue measure on the projection under \(r^2\) has density \(w\) on \((0,1)\) with no endpoint atoms and
\[
 g(s)=\sqrt{(1-s)/s}\, w(s)
\]
has a nonincreasing representative. With \(c_d=|B^d_1|/(2\pi)^d,\ V_L=(I\oplus L)V\), there exist \(\epsilon>0,\ L_0<\infty\) depending on \(V\) such that for every \(L\ge L_0,\ k>0\)
\[
 N_{V_L}(k)\le |V_L| k^d\left(c_d-\frac{\epsilon}{1+k}\right).
\]
The count includes Dirichlet eigenvalues equal to \(k^2\).

## Why it works

PROVED. For \(L\to\infty,\ k_L\to k\in(0,\infty)\), the count divided by \(L\) tends to \(c_1\int \sum_j(k^2-\lambda_j(V_y))_+^{1/2}dy\). Bracket fixed longitudinal cells by inner Dirichlet and outer mixed cylinders. Their mode counts give Riemann sums. Shrink the cells only after passing to the long limit, using smooth sections off the critical values. For \(p\) independently diverging diagonal directions the divisor is their determinant and the weight is \(c_p(k^2-\lambda)_+^{p/2}\).

CHECKED. Put \(H(z)=\int (1-z/s)_+^{1/2}w(s)\,ds\) for \(z\ge0\). For \(0<z<1\), Fubini and \(s=z+(1-z)t\) give
\[
 -H'(z)=\tfrac12\int_0^1 g(z+(1-z)t)\frac{dt}{\sqrt{t(1-t)}} .
\]
It decreases, giving convexity even after zero extension at one. Use the convex weight \(kH(\lambda/k^2)\) on \(K\). Jensen on each zero-extended eigenfunction's Fourier energy and Bessel's inequality give the phase-space integral. Strictness follows already for the first eigenfunction, whose Fourier transform has positive mass on open sets both below and above the cutoff. No affine support line agrees on that range. Integrating the free weight back gives exactly \(c_d|V|k^d\) after the factor \(c_1\). For \(r^2=1-y^2,\ |y|<1\), \(w=(1-s)^{-1/2}\), \(g=1/\sqrt{s}\) passes.

## Limits

A slab bounds frequencies away from zero for nonzero counts. Uniformity as \(k\to\infty\) separately uses the paper's two-term asymptotic, Theorem 1.2, which I did not audit. Constant-width cylinders have an atom and fail this test. The bounded-frequency comparison alone cannot give the all-energy assertion.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. A family of transverse Wilson operators is not known to be related by scalar dilations.
- Half-order Berezin inequality for convex domains (2026-12-26) · ARGUED open. Averaging removes the troublesome exponent for some profiles. Concentrating the profile at a single section loses the argument.
