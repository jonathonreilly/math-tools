---
name: A mobile midpoint in the viscosity test
does: Upgrade vanishing affine error to vanishing normalized midpoint defect at every smaller separation.
use_when: Uniform convergence is too weak to control difference quotients on collapsing pairs.
kind: rigidity
field: Infinity Laplace equation
status: proved
checked: Codex checked the sign convention, moving-point derivatives and singular negative term by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Interior-C1alpha-Estimates-for-Infinity-Harmonic-Functions-October-4-2026/interior-c1-infinity-harmonic.pdf §2, three-point flatness proposition and §3, uniform qualitative flatness
found: 2026-12-26
---

## Statement

**PROVED** Let \(U_i\) be continuous infinity-harmonic functions on the Euclidean unit ball in \(\mathbb R^n\) with uniformly bounded Lipschitz constants. The sign convention is that upper \(C^2\) tests satisfy \(D^2\phi[\nabla\phi]\ge0\), lower tests the reverse. If affine \(\ell_i\) satisfy \(\|U_i-\ell_i\|_\infty\to0\), then
\[
 \sup_{x\ne y\in B_{1/4}}\frac{|U_i(x)+U_i(y)-2U_i((x+y)/2)|}{|x-y|}\to0 .
\]

## Why it works

Set \(w=U_i-\ell_i,\ c=(x+y)/2,\ h=z-c,\ r=|x-y|\). For a defect exceeding \(\delta r\) change sign if necessary and maximize over the closed radius-\(3/4\) ball in all three variables, \(r>0\),
\[
 w(x)+w(y)-2w(z)-B(c)(r-r^{3/2}/8)-|h|^2/r^2.
\]
Take smooth \(B\ge\delta/2\) equal to that minimum on \(B_{1/4}\) and large outside \(B_{1/2}\). Positivity forces \(r\to0\). Comparison to \(z=c\) gives \(|h|\le2\operatorname{Lip}(w)r^2\). The affine slopes are uniformly bounded by evaluating on opposite half-radii. Maximizing out \(h\) bounds the expression by \(Cr+C^2r^2-B(c)(r-r^{3/2}/8)\), ensuring an interior maximum for large \(i\).

**CITED** The viscosity theorem of sums applied to \(U_i,U_i,-2U_i\) forces the test Hessian nonnegative along \((p_1,p_2,p_0)\) where \(p_1,p_2,-2p_0\) are its gradients including the affine part. Send the matrix error to zero at a fixed triple.

**CHECKED** The endpoint velocity difference is \(2a(x-y)/r\) with \(a=B(c)(1-3\sqrt r/16)-2|h|^2/r^3\ge\delta/4\). Thus \(\dot r=2a,\ddot r=0,\dot h=-(r-r^{3/2}/8)\nabla B/2=O(r)\). The penalty's second derivative stays bounded, while the radial part gives \(-3Ba^2/(8\sqrt r)+O(1)\). This contradicts the required sign.

## Limits

Qualitative, without a specified power. General nonlinearities may rotate the relative velocity and create a positive term of order \(1/r\). I did not verify the entire cylinder compactness argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. The pressure has no supplied viscosity equation with this test direction. A natural trial is regularity for anisotropic absolute minimizers. Test whether the transverse Hessian term survives for a nonquadratic Hamiltonian.
