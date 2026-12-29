---
name: Controlling all minors by shell leverage
does: Compare weighted sums of complex squared minors without a factor growing with the minor order.
use_when: A singular reference matrix is smooth up to diagonal distortions on many scales and a regular additive error.
kind: bound
field: Fermi-edge asymptotics
status: proved
checked: CHECKED a finite-matrix version by determinant interpolation and whitening.
source: https://doi.org/10.5281/zenodo.25651426 pp. 18–19, Lemma 5.1, and pp. 22–23, Lemma 6.2
found: 2026-12-26
---

## Statement

PROVED mechanism. CHECKED finite form. Let \(E\) be a finite rectangular complex matrix supported on a designated row × column block. Partition rows and columns separately into shells. Assume on every shell the restriction of \(E\) is a sum of rank at most \(r\) and Hilbert–Schmidt norm at most \(H\) (two separate summands). Write \(S=(I+EE^*)^{-1/2}, Z(E)=\det(I+EE^*)\). Let \(A=D_1(E+F)D_2\) for diagonal exponentials with complex log entries whose shell suprema sum to \(a\) over both axes. Put \(b=\|(SF)_{\rm designated}\|_1\) (trace norm), \(c=\|SF\|_{\rm HS}\). For fixed \(|u_{IJ}|\le1\), sum over equal-size row and column subsets including the empty pair. Then
\[
 \left|\sum u_{IJ}\det(A_{IJ})^2\right|\le Z(E)
 \exp\{2a(r+e^{2a}H^2)+2e^a b+e^{2a}c^2\}.
\]
On bounded sets of these norms the sum divided by \(Z(E)\) is Lipschitz in the logs and \(F\) in their indicated norms, uniformly in size.

## Why it works

CHECKED. Cauchy–Binet bounds the absolute sum by \(Z(A)\). Enlarge each diagonal modulus to at least one, possible term by term. Interpolate its log from zero. Each shell trace of \(UU^*(I+UU^*)^{-1}\) for the scaled reference \(U\) costs at most \(r+e^{2a}H^2\) by splitting off the low-rank range. The column analogue follows by transposition. The log determinant derivative pairs these diagonals with twice the log increments.

At the endpoint write \(S'=(I+UU^*)^{-1/2}\). The enlarged \(D_i\) satisfy \(\|S'D_1 S^{-1}\|\le\|D_1\|\) by positive order. Thus the whitened perturbation \(V=S'D_1 F D_2\) costs at most \(e^ac\) in Hilbert–Schmidt norm and \(e^ab\) on the designated block in trace norm. Use \(\log\det(I+X)\le\mathrm{tr}X\) for the two cross terms with \(S'U\) and \(VV^*\). Only the designated block contributes to the cross trace. Apply the complex disk derivative estimate in any unit perturbation direction to the original holomorphic sum. For extra mandatory columns \(W\), the absolute-square sum using all of them is exactly \(Z(A)\det(W^*(I+AA^*)^{-1}W)\), by extracting the top common column mark.

## Limits

Cancel reciprocal scalars before measuring the logs. A full-volume trace norm or a constant loss per shell defeats uniformity. Ordinary squares are holomorphic, modulus squares only majorize them. The infinite mesh and contour justifications were not replayed.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, worth testing on a common Gaussian reference for the doubled tori. Match extensive terms before whitening a seam correction. Kill the proposal if a single shell has area-sized leverage without cancellation or the log increments fail to sum. Wilson interactions have no determinant representation supplied here.
