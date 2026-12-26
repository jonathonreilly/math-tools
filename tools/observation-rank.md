---
name: Gaussian integration charged to observations
does: Keep an exponential quadratic reserve while paying a determinant only for localized observed differences.
use_when: A Gaussian majorant ensures integrability but its determinant would count every microscopic coordinate.
kind: bound
field: Multiscale integration of height fields
status: proved
checked: CHECKED completion, trace bound and the R and P powers by hand. No global analytic activity estimate asserted.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/BKT-universality-for-height-and-planar-spin-fields-September-24-2026/paper.pdf §9.5, averaging without microscopic volume loss | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-logarithmic-correction-for-the-planar-XY-model-October-5-2026/paper.pdf §§4.5–4.7, 6.3, initialization and terminal regulator | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-Center-Magnetization-in-the-Planar-XY-Model-October-5-2026/paper.pdf §§4.3–4.4, compulsory cover and averaging
found: 2026-12-22
---

## Statement

**PROVED** as an integration step. **CHECKED** finite-dimensional statement. For a standard real Gaussian \(g\), observation \(y+Bg\), and real matrices \(0\le A\le A_*\), assume \(B^TA_*B\le(1-\delta)I\), \(0<\delta\le1\). Write
\[
 V_*(y)=\tfrac12\sup_x[(y+Bx)^TA_*(y+Bx)-|x|^2].
\]
Then
\[
 E e^{(y+Bg)^TA(y+Bg)/2}
 \le \exp\{V_*(y)+\operatorname{tr}(B^TAB)/(2\delta)\}.
\]
Use an orthogonal direct sum for independent observation noise. If \(A=A_{\rm bad}+\sum_i c_i l_i l_i^T\) with nonnegative pieces, \(\operatorname{rank} A_{\rm bad}\le r\), the trace cost before the factor \(1/(2\delta)\) is at most \(r(1-\delta)+\sum_i c_i E(l_i^TBg)^2\).

## Why it works

**CHECKED.** Completing the square gives the optimized exponent for \(A\) and \(\det(I-B^TAB)^{-1/2}\). Enlarge only the optimized term. Integrating \(1/(1-x)\) on each eigenvalue interval bounds the log determinant by the trace divided by \(\delta\). This order keeps the rank local even for a very generous global reserve.

**PROVED · Implementation.** Observe averages on cells of side \(s\) with unit Gaussian noise. In the height construction a bad comparison box uses \(O(P^2)\) observations regardless of \(s\). A good box needs \(O(P^2)\) neighboring differences of bounded variance multiplied by \(R^{-12}\). A translated sparse cut costs \(O((R/P)R^2)\) per affected item. With \(P=R^5\) the latter two prices are each \(O(R^{-2})\). Pay bad boxes by inserting \(1\le e^{\epsilon(E-U^2)}\) on \(E>U^2\). Fix the energy reserve, then \(R,P\), then \(U\) large enough to dominate bad rank and counting costs, then the observation size \(s\). Sum over possible cut translations if the best cut depends on the field.

## Limits

The margin must survive any Hölder exponent. Gradients can have bounded variance when the field itself does not. The Gaussian estimate cannot supply convergence on bounded observations, complex direction bounds, or smallness of the physical remainder by itself. Those are separate inputs.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, high priority.** At one blocking step take a covariance on the gauge-fixed transverse space and calculate the trace for *measured* coarse curls plus observation noise. First check a single block with fixed physical support as the mesh is refined. Growth proportional to fine links or loss of the spectral margin defeats this use. It can remove a cutoff loss but also applies to U(1), so it cannot select a mass by itself.
