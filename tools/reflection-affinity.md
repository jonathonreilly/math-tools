---
name: Detecting missing trace by the affinity of reflected observations
does: Upper-bound projection onto a symmetry sector using only the weak limit of two observables and their reflected law.
use_when: The density kernel is inaccessible but one involution preserves the trial vectors and changes an observable correlation.
kind: comparison
field: Probability and operator theory, local extension
status: conditional
checked: I derived the variational and Gaussian formulas by hand. Lean checked the reciprocal tangents and threshold arithmetic in work/Affinity.lean.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental Lemmas 1 and 7 for the support and square-root motivation only. The reflection argument is local.
found: 2026-12-26
---

## Statement

**CHECKED · local extension.** On a probability space let \(R\) be a measure-preserving involution, \(U\) its pullback on \(L^2\), and \(P\) an orthogonal projection whose vectors are fixed by \(U\). Let \(A\) be positive of trace one. For a measurable observation \(Z\) let \(\nu,\nu'\) be the laws of \(Z,Z\circ R\) under the position probability \(E\mapsto\mathrm{Tr}(A1_E)\). Then
\[
 \mathrm{Tr}(PA)\le\frac{1+\int\sqrt{d\nu\,d\nu'}}2 .
\]
The integral uses densities relative to any common dominating measure. For a sequence of such data, if the laws tend weakly to nonsingular Gaussians, the right side evaluated on the limits bounds the limsup. In particular suppose the two limits are \(m\) independent pairs of standard normals with correlations \(\rho\) and \(-\rho\), respectively, \(|\rho|<1\). The liminf of the omitted mass is at least
\[
 \frac{1-(1-\rho^2)^{m/2}}2 .
\]
A common invertible rescaling of the observations does not change the result.

## Why it works

**CHECKED.** The fixed space has projection \((I+U)/2\). Pair a unit vector with its reflection, apply weighted arithmetic-geometric mean pointwise with weight \(w(Z)>0\), and average over a spectral decomposition of \(A\). This gives
\[
 2\mathrm{Tr}(AU)\le\int w\,d\nu+\int w^{-1}\,d\nu'.
\]
Take \(w\) to be the square root of the density ratio \(d\nu'/d\nu\), clipped between \(1/K\) and \(K\), using the appropriate endpoint on singular parts. The integrands relative to \(\nu+\nu'\) decrease in sum to twice the geometric mean. For Gaussian limits use the clipped ratio of the *limiting* densities. It is continuous and bounded away from zero, so one can take weak limits first. The geometric mean of the two bivariate Gaussian densities cancels the cross term, leaving an isotropic exponential with variance \(1-\rho^2\) and integral \(\sqrt{1-\rho^2}\). Multiply over the pairs.

## Limits

**CHECKED.** Invariance of the subspace as a set is insufficient. Every vector must have the specified parity. For the odd sector apply the same absolute-value bound to \(-U\). The bound is sharp for a pure nonnegative wave function with the entire position as observation and the full fixed space as trial. The weak-limit result gives no finite cutoff.

## Tried on

- **CHECKED by hand · Yang–Mills (2026-12-26), a single unused link rules out the scalar lift.** Use the four-dimensional periodic SU(2) Wilson law with Haar probability, action \(\beta\sum_p(1-\mathrm{Re\,tr}(U_p)/2)\) once per geometric square and positive trace-one slice density with this diagonal marginal. All sides and \(\beta\) tend to infinity with \(\log\beta=O(V)\) for \(V\) sites. Take consecutive collinear spatial links \(e,e'\), with only \(e'\) required to be omitted. At a link \(a\) write \(J_a\) for the sum of the four three-link spatial staples oriented in the same direction. In unit quaternions define \(Y_a=\sqrt\beta\,\mathrm{Im}(U_a\overline{J_a})\). Reflect \(U_{e'}\) in the real line through \(J_{e'}\) in four-space, taking the identity at zero staple. This is a Haar involution fixing every \(e^{-\gamma S_{\rm sp}/2}h\) with \(h\) ignoring \(e'\), for any scalar \(\gamma\). Here \(S_{\rm sp}\) is the sum of spatial square defects without coupling. The observation \((Y_e,\mathrm{Ad}_{U_e}Y_{e'})\) changes only by negating its second vector, since no spatial square uses both links.
- **CHECKED · limit input.** Steps 1–3 of the [neighboring-force argument](collinear-force.md) give three independent Gaussian pairs with variance \(C_0\) and cross covariance \(C_1\). Choose the origin at the first tail with the path to the next tail consisting of \(e\). This local limit needs no other omitted link. Here is the constant calculation. Take four independent uniform frequencies \(k_j\) on the circle, \(\lambda_j=2-2\cos k_j\), link direction 1, \(B=\lambda_2+\lambda_3,\ Q=\lambda_4,\ u=\cos k_1,\ T=B+Q+2\). The symbol is \(B-BQ/(T-2u)\). Thus
\[
 C_0=4-\mathbb E\frac{BQ}{T-2u},\qquad
 -C_1=\mathbb E\frac{2u^2 BQ}{T^2-4u^2}\ge\mathbb E\frac{BQ}{T^2}.
\]
The second identity pairs \(u,-u\), then uses independence and \(\mathbb E 2u^2=1\). Strictly \(C_0>|C_1|\) since the symbol is positive almost everywhere. Each \(\lambda_j\) has first two moments \(2,6\). Hence \(B\) has moments \(4,20\), \(\mathbb E BQ=8\) and both \(\mathbb E[BQT]\) and \(\mathbb E[BQ(T-2u)]\) equal 80. Under the probability tilted by \(BQ/8\), Jensen gives \(C_0\le4-8/10=16/5\) and \(-C_1\ge8/100\). Consequently \(|\rho|\ge1/40\).
- **CHECKED · rejection.** At \(m=3\) the limiting loss is at least \(1/2400>1/3025\). Indeed bound \(\sqrt{1-z}\le1-z/2\) at \(z=1/1600\) and multiply by \(1-z\). For a reference supported on the fixed space, the entire excluded mass is charged in either [mixed traces](mixed-projector.md) or [one-sided comparison](pinched-step.md). Thus neither can pass eventually. A trial breaking this reflection, or an argument directly about the pressure, is outside this exclusion.
