---
name: A common trial flow for many charge sectors
does: Use the entropy of possible charge locations to exclude an interval of effective stiffnesses.
use_when: A positive bounded Fourier coefficient can be compared across nested cells with a logarithmic cost per charge.
kind: rigidity
field: Two-dimensional height models
status: proved
checked: CHECKED the simultaneous linear flow construction, radial coefficient and liminf contradiction here.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/BKT-universality-for-height-and-planar-spin-fields-September-24-2026/paper.pdf §2.2–2.4, face ratio and charge gap | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-correlation-exponent-of-the-planar-XY-model-September-24-2026/paper.pdf §2.3, soft joining and forbidden range
found: 2026-12-22
---

## Statement

**PROVED.** On \(B_m=\{0,\ldots,m-1\}^2\) take free heights \(h\in(2\pi\mathbb Z)^{B_m}\) modulo a common translation. Use either of these edge laws.

1. Nearest-neighbor weight \(e^{-b}I_{(h_x-h_y)/(2\pi)}(b)\), \(b>0\). Let \(A\) be the positive unit graph Laplacian.
2. A finite step set \(J\) containing all nearest neighbors, excluding zero, invariant under the square group. Give each internal unoriented \(J\)-edge conductance \(1/(|J|v_J^2)\), \(v_J^2=\sum_{y\in J}y_1^2/(2|J|)\), take its positive graph Laplacian \(A\) and weight \(\exp[-(h,Ah)/(2k)]\), \(k>0\).

Let \(a=\lim_m\operatorname{Var}(h,A g_m)\), \(g_m(x)=x_1/m\), where the variance denotes that of the scalar pairing. Let \(\rho\) be the average of the four uniform face probabilities, and \(z_m=E e^{i(h,\rho)}\). Then \(a=0\) or \(a\ge8\pi\). More precisely on the positive branch \(0<z_m\le1\) and for every sufficiently large **fixed** integer \(G\)
\[
 \liminf_{m\to\infty} z_{Gm}/z_m\ \ge c G^{2-a/(4\pi)},
\]
with \(c>0\) independent of \(G\).

## Why it works

**PROVED.** Cutting to independent \(m\)-squares bounds the large affine standard deviation by the small one plus \(O((m^{-1}+m/M)^{1/2})\) on side \(M\). A liminf subsequence gives the limit. The earlier fractional-mean argument kills fixed nonzero integer-total face coefficients when \(a>0\). In the Bessel version first join cells softly by a Gaussian penalty on mismatches of face means minus independent seam averages. Fourier expansion of relative translations yields cell totals \(n\) with weight \(e^{-\|n-\xi\|^2/2}\), where \(\xi\) is the imposed cell total. The extra seam characteristic tends to one at fixed flux. The centered denominator tends to one by the nonzero-charge vanishing and summability at fixed \(G\).

**CHECKED.** For the exterior unit charge \(\xi\) keep each central choice \(n=e_i\). Prescribe face fluxes of the radial field \((x-x_i)/(2\pi|x-x_i|^2)\) corrected to uniform exterior flux by a smooth field of size \(O(G^{-1})\), derivative \(O(G^{-2})\). A *single* linear divergence inverse can do all this since the vectors \(e_i-\xi\) restrict to different unit vectors on the central cells. Extend linearly on a complementary basis.

Expand the log characteristic at the symmetric four-face profile of the same total. Symmetry kills its first variation, and the Hessian is bounded below by minus the centered covariance. The half-differences of opposite outward fluxes carry limiting variance \(a\) per squared coefficient. Their squared sum is at most \((2\pi)^{-1}\log G+O(1)\) by radial integration. Opposite sums are first differences of the radial field, with bounded squared sum. The loss is therefore \(G^{-a/(4\pi)}\) up to constants, paid once per location. Summing order \(G^2\) locations gives the ratio. For \(0<a<8\pi\) fix \(G\) making the bound greater than two and iterate the eventual factor \(3/2\), impossible for a positive bounded sequence.

## Limits

The uniformity is in the constant, not the threshold in \(m\). The ratio at \(8\pi\) is useful for excluding exponential contraction even though it no longer excludes the coefficient. The numerical value depends on period and Laplacian normalization. I did not independently prove the fractional phase limit or endpoint openness. **CITED** from the quadratic companion in the Bessel proof are the radial construction and finite Gaussian comparison.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A Wilson center defect can move by a change of variables. Counting gauge-equivalent positions as distinct positive sectors would give false entropy. Test that count and sign before trying a surface version. The logarithmic cost here is planar.
