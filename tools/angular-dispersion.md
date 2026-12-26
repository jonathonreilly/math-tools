---
name: Fourth harmonic test for dispersion rigidity
does: Converts several positive transfer representations into a summable defect and an isotropic inverse-Laplacian scaling limit.
use_when: The same planar covariance can be disintegrated normally to several reflection lines but no continuum symmetry is known.
kind: rigidity
field: Planar random fields
status: proved
checked: CHECKED by Codex by the half-plane Poisson calculation, the deleted-cap sign, endcap control and the signed cutoff integral. Model-specific positivity and moment estimates were not independently proved.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §4, Cauchy mixture through uniqueness of the coefficient | https://github.com/openai/math/blob/25d68c071b/preprints/The-joint-scaling-limit-of-critical-Ashkin-Teller-currents-October-6-2026/main.pdf §4, two-frame defect | https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §5, angular sum rule
found: 2026-12-22
---

## Statement

**PROVED.** The following sufficient input form separates the spectral argument from the models. Let \(C\) be a positive measure on a punctured planar frequency torus, finite off every neighborhood of zero, with \(C\{r<|p|\le2r\}\le K\) for small \(r\). Use either

- three frames at angles \(0,\pi/3,2\pi/3\) with sixfold symmetry of \(C\), or
- four frames at \(0,\pi/4,\pi/2,3\pi/4\) for the same measure. No \(\pi/4\) symmetry is assumed.

In each frame let \(k,l\) be tangential and normal frequencies. Assume that near \(k=0\), off that line, the measure projected to a rectangular period cell has form
\[
 C'(dk,dl)=\int Q_s(dl)\,\nu(dk,ds).
\]
Here \(\nu\ge0\) is finite on closed horizontal bands away from zero, \(\int_{0<|k|<\kappa}|k|d\nu<\infty\), and \(Q_s\) is the periodization of \(s\,dl/[\pi(s^2+l^2)]\), with \(Q_0=\delta_0,\ Q_\infty\) uniform. The projection agrees locally with the physical chart up to finite extra mass from other sheets, with vanishing extra mass in shrinking punctured disks. These are the representations obtained from tangential increments by positive normal transfer, with eigenvalue \(e^{-ds}\) for normal step \(d\).

Then in each frame
\[
 \int_{0<|k|<\kappa}\left(\frac{|k|-s}{|k|+s}\right)^2d\nu<\infty
\]
for small enough \(\kappa\), with integrand 1 at infinity. Every vague limit of the pushforwards under \(p\mapsto p/\delta\) off zero is \(c\,dp/|p|^2\), \(c\ge0\). In the triangular case the same \(c\) works for the full limit. The square paper obtains subsequential shape here and uses other input for normalization.

## Why it works

**CHECKED.** At \(a=|k|>0\) the boundary real part of \(((a+iz)/(a-iz))^2\) is \(\chi=\cos(4\arg(k+il))\). Poisson evaluation at \(is\) gives the square in the integral. Folding costs \(O(a)\) uniformly since \(\int_{\mathbb R}(1-\chi)\,dl=4\pi a\), the noncentral folded densities are bounded (split their sum at \(s/\text{period}\)), and the omitted tail costs \(O(a^2)\). Both endpoints obey the same estimate.

Integrate over \(\epsilon<|k|<\kappa\). Replacing the strip by a round annulus costs a bounded **upper** error. On the removed cap \(|k|\le\epsilon\) the negative part requires \(|l|<(1+\sqrt2)|k|\), just a bounded number of inner annuli. The full angular integral cancels by rotation in the triangular case. In the square case **add the inequalities for two frames** differing by \(\pi/4\). Their integrands cancel pointwise on the same physical annulus. Both defects are positive, so each is integrable.

**PROVED.** On \(r\le|k|\le2r\) the defect is at least \(1/9\) outside \(r/2\le s\le4r\). Inside, a fixed fraction of \(Q_s\) lies in \(|l|\le2r\). This bounds each band mass. Shrinking bands thus concentrate at \(s=|k|\). Multiplication by \(|p|^2\) makes each limiting mixture constant in its normal direction off \(k=0\). Two independent available normals near every nonzero point force a constant distribution.

**CHECKED.** For sixfold symmetry take a smooth radial cutoff \(Q=1\) near zero supported in a small disk and a smooth even \(q\) equal to 1 near zero and 0 beyond 1. The integral of \(Q\chi[q(|p|/h)-q(k/h)]\) against \(C\) has a full limit. Subtract 1 from both cutoffs. The radial term cancels and the strip term converges by the integrable defect and folded error. In a rotated frame the cap \(r<|p|\le2r,\ |k|\le h<r/10\) has mass \(O(h/r)\) by bounded band mass and a density \(O(1/r)\) on an interval of length \(O(h)\). Hence the rescaled tails are uniformly summable. Every limiting value equals \(c\int_0^{2\pi}\cos(4u)\log|\cos u|\,du=-\pi c/2\) by radial substitution and integration by parts. This fixes \(c\).

## Limits

The annular bound alone neither gives a nonzero coefficient nor identifies one across subsequences. Axial quarter-turns preserve the fourth harmonic. A second positive diagonal frame or another cancellation is essential. The estimate suppresses deviations from **massless** dispersion in a scale-invariant range.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, useful for a diagnostic only.** Use the positive-kernel calculation to design a filter for low transfer energies, with no planar rotation assumption. See the coverage note. A four-dimensional hypercubic action does not automatically have a positive diagonal transfer in the needed variables. A free massless field already has zero dispersion defect, so a small defect cannot certify a gap.
- **Height fluctuations of planar lattice models · ARGUED.** For another rough surface, first test the local weight matrix across a diagonal reflection. A negative direction rules out this particular square-frame argument.
