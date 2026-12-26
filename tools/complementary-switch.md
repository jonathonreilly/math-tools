---
name: Complementary orbit switches with controlled volume
does: Join two orbit halves on most pairs from one cell while bounding the unnormalized output law.
use_when: One shadowing orbit is easy to describe but its distribution may be singular or heavily biased.
kind: comparison
field: Smooth ergodic theory
status: proved
checked: Author of this entry checked the four determinant cancellation, perturbation expansion and cell normalization by hand.
source: §4 switching theorem https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-system-without-a-smooth-positive-volume-model-September-25-2026/build/sections/04-switching.tex#L19-L51 | §4 determinant and injectivity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-system-without-a-smooth-positive-volume-model-September-25-2026/build/sections/04-switching.tex#L445-L679 | §3 exterior perturbation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-system-without-a-smooth-positive-volume-model-September-25-2026/build/sections/03-linear.tex#L493-L568
found: 2026-12-22
---

## Statement

**PROVED.** Let \(S\) be a smooth diffeomorphism of a compact smooth manifold of positive finite dimension, possibly with smooth boundary, preserving a strictly positive smooth probability density \(\nu\). Fix a Riemannian distance and \(\eta>0\). There are \(C<\infty,\ B_k>0\) with \(\sum B_k^{16}<\infty\) such that for all sufficiently large \(k,\ n=2^k\), some measurable partition into at most \(\exp(CB_kn)\) cells has the following property. Draw a cell \(Q\) with mass \(\nu(Q)\), then two independent points \(x,y\) from \(\nu(\cdot\mid Q)\). For this law \(\rho\) there is a measurable set \(G\) of mass at least \(1-\eta\) and a measurable \(z:G\to M\) with
\[
 z_*(\rho|_G)\le2\nu,\quad
 \sup_G\left(\max_{0\le t\le n}d(S^tz,S^tx)+\max_{-n\le t\le0}d(S^tz,S^ty)\right)\to0
\]
for integer times as \(k\to\infty\).

## Why it works

**PROVED.** A [dyadic chord estimate](dyadic-chords.md) on stationary derivative logs feeds a finite-time triangular splitting. Choose fixed projections of future and past endpoints of complementary dimensions for each set of cell labels. Solve the two boundary problems, producing both \(z\) and its complementary join \(w\). Write \(H_{ab}=(F_a,P_b)\) for the future and past projected endpoint maps. The two output vectors \(H_{xy}(z),H_{yx}(w)\) permute the coordinates of \(H_{xx}(x),H_{yy}(y)\).

**CHECKED.** Differentiating gives the pair Jacobian as the product of the two input absolute determinants divided by the product of the two output determinants. In a common starting basis the four leading factors are \(A_xB_x,A_yB_y,A_xB_y,A_yB_x\). All cancel, including basis determinants. Relative control is essential. If each unperturbed subproduct of exterior matrices of length \(l\) has norm at most \(e^{\sigma l+a}\), \(a\ge0\), and each exterior factor changes by at most \(u\), the product error over \(m\) steps is bounded by
\[
 e^{\sigma m+a}[(1+u e^{a-\sigma})^m-1].
\]
Indeed \(j\) altered positions leave \(j+1\) intervals of total length \(m-j\). This estimate permits negative rates.

**PROVED.** Outputs stay in the same cell and recover the endpoint labels from their two trajectories. Boundary uniqueness then recovers the inputs. With injectivity, inverse Jacobian at most two and unchanged density multiplier \(1/\nu(Q)\) on each cell square, projection gives the stated unnormalized law.

## Limits

**ARGUED.** I did not reconstruct the nonlinear boundary solver, all scale choices or the symbolic construction. Neither an arbitrary measurable conjugacy nor taking dimension to infinity preserves the quantitative smooth hypotheses. Renormalizing after discarding pairs changes the factor.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Open. On two short periodic Wilson histories exchange opposite endpoints and transport the hidden half-paths in complementary pairs. The joint log density change includes both Haar Jacobian and action. Test whether the leading bulk terms cancel and square the remaining relative error only on a swap-invariant good set. The direct swap fails a one-plaquette test. See [coverage](../coverage/openai.md) for a sufficient quantitative version and its limits.
