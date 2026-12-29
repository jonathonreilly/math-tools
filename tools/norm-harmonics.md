---
name: High harmonics of a norm from two moments
does: Bound the spherical energy in degrees at least four by the difference of two squared moments, sharply enough to absorb a signed pairing error.
use_when: One has convex homogeneous data of fixed unit-ball volume and needs a global strict estimate away from the Euclidean norm.
kind: bound
field: Convex geometry and spectral estimates
status: proved
checked: CHECKED by Codex, curvature calculation and an independent exact polynomial certificate for the scalar inequalities in work/norm_check.py and work/norm.log
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pettys-projection-volume-conjecture-in-dimensions-at-least-four-September-24-2026/paper.pdf §4, strict norm estimate and proof of the scalar bounds
found: 2026-12-26
---

## Statement

**PROVED** For \(n\ge4\) let \(k=1\) in dimension four and \(k=2\) otherwise. Use uniform spherical probability \(E\), and \(Q\) the orthogonal projection onto even harmonics of degrees at least four. For every norm \(g\) on \(\mathbb R^n\) with \(Eg^{-n}=1\),
\[
 c\|Qg^k\|_2^2\le (Eg^k)^2-(Eg^{k-1})^2,\qquad
 c=\frac{1+4(n+2)(2/k+(n-1)/k^2)}{(n+1)(n+3)} .
\]
Equality requires \(g=1\) on the sphere. No affine positioning is required.

## Why it works

**CHECKED** With \(p=n-1,\ d=2n+8\), choose \((\beta,w)=(1/2,3/14),(2/3,1/3),(2/3,1/2)\) for \(n=4,\ n=5,6,\ n\ge7\) respectively. At \(z>0\) set
\[
 e=(z^{-n}-1)/n,\quad M=z^k-1+ke,\quad W=z^k-z^{k-1}+e,\quad
 G=\beta M1_{z>1},\quad D=z^k-1-G,\quad I=\int_1^{\max(1,z)}(M')^2 .
\]
The zero-mean correction \(e(g)\) makes \(M\ge0\) vanish to second order at one. Convexity gives \(\Delta_Sg+pg\ge0\) by tangential trace. Multiply by \(I(g)\), integrate by parts and use \(G'^2=\beta^2 I'\). The first two nonconstant even eigenvalues give
\[
 2n\,\mathrm{Var}(G(g))+d\|QG(g)\|^2\le p\beta^2 E[gI(g)] .
\]
For nonsmooth norms convolve in ambient space, using \(p\partial_r g_\epsilon\) in place of \(pg_\epsilon\) until the limit. Bounded gradients converge at differentiability directions.

Use weighted Cauchy on \(QG+QD\) with weights \(w,1-w\), bounding the second squared norm by variance. Write \(m=Eg^k-1,\ l=Eg^{k-1}-1,\ t=EG\). Then \(0\le t\le\beta m,\ 0\le l\le(k-1)m/k\) by the preceding positivity and power means. The resulting bound is
\[
 E\mathcal L(g)+c\left(\frac{2nt^2}{wd}-\frac{(m-t)^2}{1-w}\right),\qquad
 \mathcal L(z)=c\left(\frac{p\beta^2 zI-2nG^2}{wd}+\frac{D^2}{1-w}\right).
\]
The parenthesis is increasing up to \(m\). At \(t=\beta m\) its contribution is at most \((2k-1)m^2/k^2\le m^2-l^2\). The pointwise bound \(\mathcal L\le2W\) adds \(2(m-l)\), as required.

**CHECKED** A shorter exact scalar check is in [the script](../work/norm_check.py) with [rational coefficients](../work/norm.log). Below one, \(2W\ge(n+2k-1)(z-1)^2\) by its second derivative and \(|D|\le k|z-1|\). Check \(n+2k-1>ck^2/(1-w)\) and the preceding mean coefficient. Above one, form \(P=z^{2n}(2W-\mathcal L)\) directly by squaring and integrating the derivative. For \(n=4,\ldots,9\), multiply by \(z^a\) for \(a=24,20,1,0,0,0\), respectively. In \(x=z-1\) the first two coefficients vanish and **all** subsequent coefficients through the degree are positive.

For \(n\ge10\) multiply \(P\) by \(9(n+4)(n+1)(n+3)n^2(n-1)(2n+1)\). Group as \(z^{2n}\sum_{i=0}^4 q_i x^i+z^n\sum_{i=0}^2 r_i x^i+T\). All grouped coefficients are polynomials in \(n\) of degree at most seven. Indeed the integral has denominators \(3,n-1,2n+1\), the squared corrections cost \(n^2\), and \(c\) cancels the two denominator factors. In the basis \(\binom{n-10}j\) the log gives nonnegative forward differences with positive constant terms for \(q_0+r_0/8,q_1,\ldots,q_4,-r_0,r_1,r_2\) and both scalar margins cleared by \((n+4)(n+1)(n+3)\). Thus for \(j\ge3\), \(\binom nj\le2^{-j}\binom{2n}j\) absorbs \(r_0\). At zero and one the coefficients vanish by \(M(1)=M'(1)=0\) and \(W(1)=W'(1)=0\). The quadratic coefficient before scaling is \(n+2k-1-ck^2/(1-w)>0\). This proves strictness off one.

## Limits

**CHECKED** The computation uses exact fractions and a hand degree bound. It is not a Lean proof. The same constants do not cover dimension three. Replacing a norm by a general positive function removes the tangential Hessian sign.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use. The needed measure is uniform on a sphere and the energy must come from a norm. Test the convexity of a homogeneous extension first. Gauge-invariant plaquette potentials do not automatically meet this condition.
- **ARGUED** Mahler volume product (2026-12-26) · Open as a possible exclusion of smooth extremizers with large higher modes. A useful test would first bound the same two moments from the polar-volume constraint. No such reduction was obtained.
