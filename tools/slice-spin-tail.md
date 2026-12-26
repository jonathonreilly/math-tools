---
name: An exponential spin cutoff for positive SU(2) boundary kernels
does: Bound relative squared Fourier truncation error by the number of links and their local action strength, independently of the interior volume.
use_when: Each link separately enters as a positive mixture of exponentials of real linear functions on the unit three-sphere.
kind: bound
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: Codex derived the rotation and Laplacian estimates by hand. Lean checked the weight count, exponent arithmetic and final allocations.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026.pdf §6.3 motivates the positive-witness test only. This cutoff is an original supporting derivation for dyadic-witness.md, not a claim of that paper. See coverage.md and work/Slice.lean
found: 2026-12-22
---

## Statement

**CHECKED — hand derivation.** Identify \(SU(2)\) with the unit quaternions \(S^3\) with normalized Haar measure. Take \(0\ne f\in L^2(SU(2)^m)\). For almost every fixing of the other variables suppose each one-link section is
\[
 g\mapsto \int_{\mathbb R^4} e^{v\cdot g}\,d\nu(v),\qquad
 \nu\ge0,\quad \nu\ \text{finite},\quad |v|\le R\ \text{on its support}.
\]
The measure may depend on all other variables. For integer \(L\ge0\) let \(\Pi_L\) retain, in each variable, all matrix coefficients of highest weight \(\ell\le L\), i.e. spin at most \(L/2\). Then for every \(s>0\),
\[
 d:=\frac{\|(1-\Pi_L)f\|_2^2}{\|f\|_2^2}
 \le 4m\,\exp\!\big(2R(\cosh s-1)-s(L+1)\big).
\]
For \(R>0\) this gives
\[
 d\le 4m\exp\!\left[-\min\left\{\frac{(L+1)^2}{8R},\frac{L+1}{2}\right\}\right].
\]
For \(R=0\) the sections are constant. This is a sufficient bound, allowed to exceed one.

## Why it works

**CHECKED.** Work in one variable. For a unit imaginary quaternion \(u\), follow the circle \(g_\theta=(\cos\theta+u\sin\theta)g\). At \(\theta-is\) its real part as a complexified four-vector is \(\cosh(s)g_\theta\). Positivity therefore gives
\[
 |f(g_{\theta-is})|\le e^{R(\cosh s-1)} f(g_\theta).
\]
The section is entire along this circle by bounded support. Moving its periodic Fourier integral multiplies mode \(k\) by \(e^{ks}\). Square, average in \(\theta,g\) and then over all \(u\). **CITED** Peter–Weyl, Schur orthogonality and the elementary representation theory of \(SU(2)\). On degree \(\ell\) the torus weights are \(\ell-2k,\ 0\le k\le\ell\), once each, by using monomials of degree \(\ell\) in two coordinates. All axes are conjugate, so the average of each weight projection is the identity divided by \(\ell+1\) on the irreducible left factor. Thus if \(f_\ell\) denotes the single-link component,
\[
 \sum_{\ell\ge0}\frac{\sum_{k=0}^{\ell}e^{2s(\ell-2k)}}{\ell+1}\|f_\ell\|_2^2
 \le e^{2R(\cosh s-1)}\|f\|_2^2 .
\]
For \(k\le\lfloor\ell/4\rfloor\) the exponential is at least \(e^{s\ell}\), and at least a quarter of the terms qualify. This bounds the squared tail past \(L\). Integrate over the other links. The single-link projections commute, so the sum of their lost masses bounds the joint loss. Use \(\cosh s-1\le s^2\) on \([0,1]\) by the power series and take \(s=\min(1,(L+1)/(4R))\).

**CHECKED — independent differential estimate.** For a nonzero section \(\Delta\log f\) is the tilted mean of \(-3v\cdot g\) plus the variance of the tangent gradients, hence at least \(-3R\). Integration by parts gives \(2\int|\nabla f|^2=-\int f^2\Delta\log f\le3R\int f^2\). The degree-\(\ell\) spherical eigenvalue is \(\ell(\ell+2)\). Consequently \(d\le 3mR/[2(L+1)(L+3)]\). This second proof checks the normalization and gives a weaker large-\(L\) estimate.

**CHECKED — a second route that also replaces the bulk integral.** For an even-time SU(2) slab in the application below let \(K=T^{D/2}\) before normalization. There are \(M=N(D+1)\) plaquette factors including the boundary halves. Write a weight of strength \(b\in\{\beta,\beta/2\}\) as \(e^{-2b}\exp x,\ x=b(1+\tfrac12\operatorname{Re}\operatorname{tr} U_p)\in[0,2\beta]\). Keep terms through degree \(k\ge0\) of the last exponential. The relative loss satisfies
\[
 e^{-x}\sum_{r>k} x^r/r!\le 2^{-(k+1)}e^{-x}\sum_{r\ge0}(2x)^r/r!
 \le 2^{-(k+1)}e^{2\beta}.
\]
The loss of a product of factors with ratios in \([0,1]\) is at most the sum of the losses. Integration preserves the resulting pointwise bounds
\[
 (1-\tau)K\le\widehat K\le K,\qquad \tau=M2^{-(k+1)}e^{2\beta}.
\]
Take \(\tau<1\). These are kernel inequalities. Use absolute values of test functions to get \(\|\widehat K\|_{\rm op}\le\|K\|_{\rm op}\). Also \(\|\widehat K\|_{\rm HS}\ge(1-\tau)\|K\|_{\rm HS}\). Thus for \(e(K)=1-\|K\|_{\rm op}^2/\|K\|_{\rm HS}^2\) one has \(e(K)\le 2\tau+e(\widehat K)\). No operator order between the two kernels was used.

Each boundary variable occurs in five factors, giving degree at most \(5k\) in that quaternion and highest weight at most \(5k\). Apart from one overall scalar that cancels, all coefficients are polynomials in \(\beta\) with rational coefficients in quaternion coordinates. To integrate any internal link, kill monomials odd in a coordinate. For exponents \(2a_i\) use
\[
 \int_{S^3}\prod_{i=1}^4 g_i^{2a_i}\,dg
 =\frac{\prod_i(2a_i-1)!!}{\prod_{j=0}^{\sum a_i-1}(4+2j)}
\]
with empty products equal to one. This follows by taking a standard four-dimensional Gaussian, dividing the coordinate moment by the independent radial moment. Consequently the test can use finite polynomial kernels without approximating Haar measure. For \(\tau\le1/24008\) use \(2\tau\) in place of the lost mass, with the dyadic test applied to \(\widehat K/\|\widehat K\|_{\rm HS}\). The [finite scalar checks](../work/openai/b21/Slab.lean) cover the product inequality, normalization loss and budget, leaving the exponential estimate and Haar integral to the hand proof.

## Limits

The estimate concerns squared \(L^2\) norm, hence Hilbert–Schmidt mass for a kernel. It does not approximate each small eigenvalue relatively. An arbitrary signed mixture loses the pointwise domination. The representation cutoff of a single boundary link is different from truncating every plaquette of the path integral. The compressed state count can still grow exponentially in the spatial volume.

## Tried on

- **CHECKED — SU(2) Wilson transfer (2026-12-22), boundary truncation works.** For even \(D\ge4\), split each spatial plaquette equally between its two adjacent time steps. The positive kernel of \(T^{D/2}\) is a path integral over a slab. Hold all links but one boundary spatial link fixed. Its four spatial plaquettes have weight \(1/2\) each and its one inward time plaquette weight 1. Each \(\frac12\operatorname{Re}\operatorname{tr}U_p\) is a real linear functional of norm one in that quaternion, even with its orientation reversed. Integrating the interior gives the stated mixture with \(R=3\beta\). The two slices have \(m=2N\) links for \(N=3\) times the spatial lattice volume. Projection in both variables gives the exact orthogonal compression of the kernel. Left and right group translations preserve each degree, so all local gauge projections commute with the cutoff.
- **ARGUED — Yang–Mills mass gap (2026-12-22), retained estimate open.** With \(z=\log(96032N)\), take \(L+1\ge\max\{2z,\sqrt{24\beta z}\}\). This gives \(12004d\le1\). A local dimension bound is \(\sum_{\ell=0}^L(\ell+1)^2\). Use [dyadic witnesses](dyadic-witness.md) on the remaining operator. This reduction also has an abelian analogue and cannot supply the missing group dependence. First check the surviving low-spin, gauge-invariant winding and contractible modes.
- **CHECKED** [Slice.lean](../work/openai/b21/Slice.lean) covers weight counting and scalar inequalities conditional on the analytic inputs. Neither the group analysis nor any Wilson integral has been formalized here.
