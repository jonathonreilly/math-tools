---
name: Mixing of group products from directional Fisher information
does: Controls the full distance to Haar for independent factors with arbitrary centers by bounding each Laplace eigenspace.
use_when: A long word uses many independent letters once each and a trivial spectral bound would leave a divergent tail.
kind: decay-and-gaps
field: Compact Lie groups and lattice gauge theory
status: claimed
checked: CHECKED by Codex by hand, with finite algebra in work/Joined.lean. Derived here.
source: https://hexagonmath.org/2612.07648v1 §§7–8, pp. 11–14 motivate a source test. This mixing lemma is a separate derivation.
found: 2026-12-28
---

## Statement

**CHECKED by hand, derived here.** Let \(G\) be a compact connected Lie group with bi-invariant metric and probability Haar measure. Let \(X_1,\ldots,X_m\) be independent with positive smooth densities \(p_i\). For a unit Lie algebra vector \(v\), set \(D_v p(x)=\partial_t p(x\exp(tv))|_{t=0}\). Assume
\[
 \sup_{\|v\|=1}\int (D_v\log p_i)^2p_i\le B_i,\qquad 0<B_i<\infty .
\]
Write \(u\) for the Haar density of the ordered product, allowing fixed group elements between factors. If \(a>0\) runs over distinct eigenvalues of the nonnegative Laplacian and \(d_a\) is their multiplicity, then
\[
 \|u-1\|_2^2\le\sum_{a>0}d_a\prod_i\frac{B_i}{B_i+a}.
\]
The statement applies conditionally given an exterior with the indicated independence. The fixed elements may depend on that exterior.

On unit quaternions with their round metric, take \(p_i(x)\propto e^{b_i\langle x,z_i\rangle}\), \(|z_i|=1,\ 0\le b_i\le B,\ B>0\). For each integer \(1\le r\le m/2\),
\[
 \boxed{\quad\|u-1\|_2^2\le 2(B/r)^2
       \left(\frac{B}{B+3}\right)^{m-2r}.\quad}
\]
Translations and inversions preserve this family. There is no logarithmic loss in the length needed to mix.

## Why it works

**CHECKED.** For \(Kf(y)=\int f(xy)p(x)\,dx\), the derivative along \(\exp(tv)y\) is
\(-\int (f(xy)-Kf(y))D_v\log p(x)\,p(x)\,dx\)
by a change of variables. Take the supremum in one direction for real \(f\), square and integrate. Cauchy–Schwarz gives
\[
 \|\nabla Kf\|_2^2\le B(\|f\|_2^2-\|Kf\|_2^2).
\]
Translations preserve eigenspaces. On an eigenfunction of eigenvalue \(a\), the left side is \(a\|Kf\|_2^2\) by integration by parts. Multiply the resulting norm bounds in product order and sum squared Hilbert–Schmidt norms over the nonconstant spaces. The composed kernel after removal of its constant projection has rows \(u(xy^{-1})-1\), all with the same squared integral. **CITED standard input.** The compact Laplacian has a complete orthonormal eigenbasis. The convolutions need not be simultaneously diagonalizable.

**CHECKED specialization.** Translate the center to \(1\). In a unit quaternion direction the score equals \(-b x_i\) after rotating the imaginary axes. Differentiating \(x_i e^{b x_0}\) along that circle and integrating gives \(b E x_i^2=E x_0\), hence the score variance is at most \(b\). On the round three-sphere the degree \(k\) eigenvalue is \(k(k+2)\) with multiplicity \((k+1)^2\). Restricting harmonic homogeneous polynomials gives the eigenvalue by the polar Laplacian, and removing squared-radius multiples from degree \(k\) gives \(\binom{k+3}3-\binom{k+1}3\) dimensions. Polynomial density and harmonic decomposition exhaust the space.

For \(k\ge1\) use two blocks of \(r\) factors each with \((1+a/B)^r\ge ra/B\). This bounds the tail by
\((B/r)^2\sum_{k\ge1}(k+1)^2/[k(k+2)]^2\le 2(B/r)^2\).
Use \(a\ge3\) on the remaining factors. As a separate scale check, a step with center \(1\) has quaternion mean \((E x_0)1\). For common large tilt \(B\), integrate the derivative of \((1-x)\sqrt{1-x^2}e^{Bx}\) on \([-1,1]\) to get \(B E(1-x)=1+E[x/(1+x)]\le3/2\). Thus a product of \(o(B)\) aligned steps still has real mean approaching one.

## Limits

**CHECKED.** A repeated letter and its inverse can cancel all mixing. For general \(G\) the series can diverge at short lengths. Conditioning on the product itself destroys independence. The library's **staple-commutator-openai-b12.md** also obtains mixing on a linear scale in an intermediate SU(2) block. Its final word reuses letters in commutators. The directional estimate here handles arbitrary densities on compact groups with a single occurrence per letter. No improvement of the commutator estimate is asserted. [Lean source](../work/Joined.lean) and [log](../work/lean-joined-1.log) check the energy rearrangement, integer power inequality and polynomial tail comparison. Differentiation, spectral analysis and integral estimates are hand checks.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED as a test of raw holonomies.** In four-dimensional Wilson theory with sides at least three, condition on every link off one straight row. Each remaining link belongs to six plaquettes, none containing another selected link, so its tilt is at most \(6\beta\). For a winding product of length \(D\), take \(B=6\beta>0,\ r=\lceil B\rceil\) when \(2r\le D\). Any Haar-mean-zero function \(f\) of this product has conditional mean bounded in magnitude by \(\|f\|_2\) times the displayed square root. In particular a bounded odd sign can have vanishing long-time correlation merely from this one row. It cannot by itself diagnose decay of the full charged sector. The [joined rectangles](joined-loop-zero.md) give a gauge-invariant application.
- **ARGUED.** For a proposed proof of a confinement area law, compare with U(1) and divide the exponent by enclosed area on large squares. This argument gives only perimeter suppression and has an Abelian analogue.
