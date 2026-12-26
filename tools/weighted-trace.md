---
name: Removing a spectral block before Gaussian comparison
does: A signed Schur estimate and a resolvent at high imaginary part control an unnormalized trace error with only a logarithmic dimension cost.
use_when: The full matrix is too large for replacement and the distant levels have reciprocal cancellation.
kind: bound
field: Local random matrix statistics
status: proved
checked: CHECKED by Codex — derived the deterministic norm bound and the conditional second moment for the signed tail. The probabilistic estimates for the graph cutoffs were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/GOE-bulk-universality-for-fixed-degree-random-regular-graphs-September-23-2026/build/sections/05-switching.tex#L306-L516 §5, weights and signed tail | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/GOE-bulk-universality-for-fixed-degree-random-regular-graphs-September-23-2026/build/sections/05-switching.tex#L517-L607 §5, second cut | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-energy-universality-for-weak-Anderson-disorder-on-random-regular-graphs-October-5-2026/build/sections/07-insertion.tex#L358-L550 §7, random potential version
found: 2026-12-22
---

## Statement

**PROVED, deterministic step with constants made explicit.** Let \(H=\left(\begin{smallmatrix}A&B\\ B^*&D\end{smallmatrix}\right)\) be a finite Hermitian matrix. Write \(G_M(z)=(M-zI)^{-1}\), \(\Im z>0\). Use positive definite block weights \(U,V\). Suppose at height \(h>0\)
\[
 \|U^{-1}G_A(ih)U^{-1}\|\le C,\qquad
 R=C(1+|z-ih|/h+|z-ih|^2/(h\Im z)).
\]
Let \(S=\|UBG_D(z)B^*U\|,\ Q=\|V^{-1}G_D(z)V^{-1}\|\). If \(RS<1\), then
\[
 |\operatorname{Tr}G_H(z)-\operatorname{Tr}G_A(z)|
 \le|\operatorname{Tr}G_D(z)|
 +\frac{R^2 S\,\operatorname{Tr}U^2+R\|UBV\|_{\rm HS}^2 Q^2\|V\|^2}{1-RS}.
\]
Norms without subscripts are operator norms.

## Why it works

**CHECKED.** With \(G=G_A(ih)\), both \(G^*G\) and \(GG^*\) equal \(\Im G/h\). Thus the two mixed norms with one inverse weight are at most \(\sqrt{C/h}\). With \(t=z-ih\) expand \(G_A(z)=G+tG^2+t^2G G_A(z)G\). This puts the uncontrolled spectral parameter only on the unweighted middle factor and gives the bound \(R\) with both weights. The weighted upper block of the full inverse has norm at most \(R/(1-RS)\), and differs from its isolated version by at most \(R^2S/(1-RS)\). Restoring the trace costs \(\operatorname{Tr}U^2\). The lower block adds a trace with \(BG_D^2B^*\). Use \(\|V^{-1}G_D^2V^{-1}\|\le Q^2\|V\|^2\) and the two Hilbert–Schmidt factors. No positivity of a complex square is required.

**PROVED / CHECKED.** For original positions \(x_j\) the papers use diagonal weights \((|x_j|+h)^{-1/2}\) inside and \(|x_j|^{-1/2}\) outside. With linear counts their squared traces grow logarithmically over polynomial windows. To estimate \(S\), replace the far resolvent by the diagonal reciprocals first at cost \(\|UBV\|_{\rm HS}^2\) times the weighted replacement error. If the columns of \(UB\) are conditionally independent real centered Gaussians of common covariance \(W\) given the positions and inner marks, the replacement sum has conditional mean \(W\sum 1/x_j\). The mean squared Hilbert–Schmidt fluctuation equals \(((\operatorname{Tr}W)^2+\operatorname{Tr}W^2)\sum 1/x_j^2\) by the fourth moment. Retain the signs until this step.

## Limits

**CHECKED.** The inner condition is easy at large \(h\) if the diagonally weighted perturbation has small norm there. The return to fixed \(z\) can cost order \(h\), squared in the trace difference. Absolute far tails would often leave an order-one error. The bound concerns resolvents, with no automatic uniformity down to the real axis.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct use.** In an electric representation cutoff, first check whether the far correction has a compensating sign or a small absolute tail. At a spectral parameter below the entire high-energy block all denominators have the same sign, defeating the main cancellation. A resolvent error at fixed height also does not bound all thermal multiplicities.
