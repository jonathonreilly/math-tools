---
name: Block Gram deformation for mixed intrinsic volumes
does: Compare a mixed intrinsic volume coefficient with a product of block coefficients and bound the directional overlap by the deficit.
use_when: Coefficientwise comparison is needed and a linear deformation changes both face areas and exterior angles.
kind: comparison
field: Convex geometry
status: proved
checked: CHECKED by Codex by hand for cancellation by nearest projection, sign of the Jacobian and rounding loss.
source: https://doi.org/10.5281/zenodo.25657561 PDF pp. 3–8, §§01–06, Lemmas 1–2 and Theorems A–B
found: 2026-12-26
---

## Statement

PROVED. Let nonempty compact convex sets \(K_j\subset\mathbb R^n\) have a finite nonempty label set A of size \(k\le n\) partitioned into m nonempty blocks \(B_i\) of sizes \(a_i\). Write \(\Phi(S)=[\prod_{j\in S}x_j]V_{|S|}(\sum_{j\in S}x_j K_j)\), with intrinsic volumes normalized by the Steiner coefficients \(\kappa_{n-a}V_a\), \(\kappa_l\) unit ball volume. Then \(\Phi(A)\le\prod_i\Phi(B_i)\). For positive block factors put \(\delta=1-\Phi(A)/\prod_i\Phi(B_i)\), \(b=(mn+m)(mn+m+1)\). If \(k=n\), mutually orthogonal \(a_i\)-planes \(H_i\) exist with
\[
 \sum_i(1-\Phi(\operatorname{proj}_{H_i} B_i)/\Phi(B_i))\le8 b\delta .
\]
Projection acts on every set of the block.

## Why it works

PROVED. Start with full-dimensional polytopes and positive x. Deform the product of the block sums by \(G_t^{1/2}\), \(G_t=(1-t)I+t S^*S\), S addition. The endpoints give the product (squared distances add in the integral of \(e^{-\pi d^2}\)) and the ordinary sum up to isometry. CHECKED. For velocity B times position, nearest projection p gives the derivative of that integral as \(\int e^{-\pi d^2}\operatorname{tr}(B Dp)\) by parts. On each face region Dp is its tangent projection. Separate dimensions by global scaling **before** taking label coefficients. This eliminates the angle derivatives collectively. Only faces with block dimensions \(a_i\) survive, with nonnegative mixed face volumes times current exterior angles.

For block tangent frame U put \(H=U^*(S^*S-I)U\). The area stretch \(J=\sqrt{\det(I+tH)}\) satisfies \(J'/J=-t\operatorname{tr}(H^2(I+tH)^{-1})/2\), since H has zero block diagonal. Let \(M_i\) be the mean tangent projector with probabilities proportional to block mixed face volume times original angle. With \(c=\sum_{i<j}\operatorname{tr}(M_iM_j)\), normal-cone change of variables gives \(J\gamma_t\ge(1-t)^{mn}\gamma_0\). Since \(I+tH\le(1-t)^{1-m}I\), integration gives \(c\le b\delta\).

PROVED rounding. Draw independent tangent frames \(U_i\), \(R_i=U_iU_i^*\). When k=n, \(X=\sum\operatorname{tr}((I-R_i)M_i)\) has mean ≤2c by \(\operatorname{tr}(\sum M_i)^2\ge n\) (trace of the square), and \(Y=\sum_{i<j}\operatorname{tr}(R_iR_j)\) has mean c. Pick \(2X+4Y\le8c\). CHECKED. Orthogonalize the concatenation by SVD at squared cost ≤2Y since \((s-1)^2\le(s^2-1)^2\) for singular values. The squared projection loss against the means is then ≤2X+4Y. Contract the orthogonal complement of each new plane to zero. The transformed angle is at least J times its old value, so the retained fraction is at least the mean squared projected Jacobian. Use \(1-\prod\cos^2\theta_j\le\sum\sin^2\theta_j\). Pass by Hausdorff continuity and compactness.

## Limits

The sign depends on a partition and nonnegative mixed face coefficients. Positivity of the entire polynomial is insufficient. The rounding argument needs full total dimension. I did not check the further inradius or sharpness examples.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct application. A determinant from a Gaussian expansion would need positive face weights after taking Wilson coefficients. Failure already on a single signed recoupling would stop this transfer. The source application is the Betke–Weil mixed-volume problem.
