---
name: Gaussian chains and two-way transfer across a cut
does: Move typical boundary estimates between cut and restored laws even when the probability of the hard pin tends to zero.
use_when: The restored interactions live inside a separated core and centered conditioning minimizes fluctuations.
kind: comparison
field: Integer heights and planar XY
status: proved
checked: CHECKED the fixed-graph chain limit, precision sign, projection identity and both probability bounds here.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/BKT-universality-for-height-and-planar-spin-fields-September-24-2026/paper.pdf §§2.1, 3.5–3.6, Gaussian comparisons and topology change | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-correlation-exponent-of-the-planar-XY-model-September-24-2026/paper.pdf §§2.1, 3.5, Bessel comparison and restoration
found: 2026-12-22
---

## Statement

**PROVED.** Use heights in \(2\pi\mathbb Z\) on a fixed finite graph, with edge weights \(p_b(j)=e^{-b}I_j(b)\) on jumps \(2\pi j\), \(b>0\), or centered discrete Gaussian gradient weights. Allow centered nonnegative quadratic penalties and centered pins. Fix or confine free constants so all probabilities below exist. From a centered cut law \(\mu\), restore edges or centered nonnegative quadratic forms with **all** primary sites in a core \(H\), obtaining \(\nu\propto Q_\Delta\mu\). Use disjoint guard sites \(p\), with feasible guard values \(u\) and positive joint zero-pin probability. Set
\[
 r_H(u)=\frac{P_\mu(h_H=0\mid h_p=u)}{P_\mu(h_H=0\mid h_p=0)},\quad
 r_\Delta(u)=\frac{E_\mu(Q_\Delta\mid h_p=u)}{E_\mu(Q_\Delta\mid h_p=0)},\quad
 D=-\log E_\mu r_H.
\]
Then \(0\le r_H\le r_\Delta\le1\) and
\[
 r_H\le d\nu_p/d\mu_p=r_\Delta/E_\mu r_\Delta\le e^D .
\]
For a sequence with \(\sup D<\infty\) and \(\lim_{\eta\downarrow0}\limsup_n\mu_n(r_H\le\eta)=0\), guard events have vanishing probability under one law iff they do under the other.

## Why it works

**CHECKED.** Replace each Bessel jump by the sum of \(N\) independent integer increments with mass proportional to \((b/(2N))^{j^2}\), \(N>b/2\). Their single log transform is \(b(\cosh t-1)/N+O_t(N^{-2})\). The sum converges to the difference of two independent Poisson variables of mean \(b/2\), with fixed exponential moments. Match endpoints by linear equalities. A spanning forest and the remaining edge probabilities bounded by one give domination on each fixed graph.

**CITED** lattice Gaussian covariance minimality, also derived in the first source. On parallel affine and centered fibers, differentiating the log ratio under precision increment \(B\ge0\) gives \(-\operatorname{tr}B(\Sigma_{\rm aff}-\Sigma_0+mm^T)/2\le0\), with \(m\) the shifted mean. This gives the upper bound. Add the full core pin. Every restored chain then supplies its zero-jump probability in both fibers, so its factor cancels. This gives the lower bound. Bayes normalization and
\(\mu(A)\le\mu(r_H\le\eta)+\nu(A)/\eta\)
give the two transfers.

**PROVED · Checking the small tail.** For a smear \(X\) with zero-guard variance \(v_0\), the same covariance comparison under real tilts gives
\[
 E|E(X\mid p)-L(p)|^2\le E|X-L(p)|^2-v_0,\qquad
 E(e^X\mid p)\ge e^{E(X\mid p)+v_0/2}.
\]
The first is orthogonal projection and the second integrates a conditional log-transform Hessian. Approximate by finitely many Gaussian regression probes. If their limiting residual variance tends to the zero-guard variance and the full exponential moments converge with uniform integrability, equality in the limit forces the nonnegative Laplace error to vanish in \(L^1\). For hard pins use decreasing soft ratios \(R_J\ge r_H\). The exact error \(E R_J-e^{-D}\) vanishes in the iterated limit when both determinant limits agree. For separated Gaussian pin spaces with singular values \(s_i\), \(\sup s_i<1,\sum s_i^2<\infty\), the limiting ratio is \(\exp(-\tfrac12\sum s_i^2\xi_i^2/(1-s_i^2))>0\) for independent standard normals.

## Limits

Take subdivision to infinity on each fixed graph first. Bare inverse precision on the subdivided network need not be uniform. The last determinant and approximation assumptions require actual separation estimates. I did not verify all mixed-domain limits. No conclusion for arbitrary prescribed guard values or a uniform lower density follows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as an analogy.** Compare a cut torus to the rejoined one using the guard law. Test whether a normalized restoration likelihood stays away from zero in probability on configurations with typical boundary holonomy. The affine covariance order is unavailable for general Wilson links. Even mutual transfer of rare events alone gives no \(1/100\) bound. The quantitative test in [the Wilson note](../work/openai/b03/wilson.md) avoids assuming that order.
