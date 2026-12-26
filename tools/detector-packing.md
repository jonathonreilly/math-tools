---
name: Packing spectral windows from weighted data
does: Convergence away from a blind spectral point plus a uniform two-window bound controls orbit mass by finite susceptibility.
use_when: Only marked spectral measures have limits and the unweighted measure may carry large invisible mass.
kind: bound
field: Integrable lattice models
status: proved
checked: Codex, checked the detector division, overlap sum and limit order
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026.pdf §§4–5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Gaussian-free-field-limit-of-the-balanced-six-vertex-model-with-variance-multiplier-1-over-arcsin-c-over-2-September-23-2026/build/sections/05-normalization.tex#L337
found: 2026-12-22
---

## Statement

**PROVED** (packing step). Let positive finite measures \(\zeta_B\) on real sample arrays \(f_s\) have total mass \(I_B\), \(\limsup I_B/B\le D\). Suppose that in a bulk interval of length \((1-\gamma)B/\eta\), for every fixed \(0<\gamma<1,\ \eta>0\) fixed, the following hold:

1. At any fixed finite set of sample offsets, integrals of bounded continuous cylinder tests against \((1-f_s)^2\zeta_B\) converge uniformly under bulk translation to the corresponding integrals against \((1-f_s)^2\mu\), for each sampled \(s\), with translation-invariant \(\mu\).
2. For separated bulk samples \(\int (1-f_s)^2(1-f_t)^2d\zeta_B\le C e^{-2\eta|s-t|}\).
3. For each large fixed window length \(T\), some continuous \(0\le F_T\le1\) on \(O(T)\) samples with offsets in \([0,T]\) vanishes near the all-ones point, is bounded by \(C\sum_j(1-f_{s_j})^2\) with uniform \(C\), and integrates to at least \((T-C)\kappa\) under \(\mu\). These tests are available at all translates inside the bulk interval.

Then \(\kappa\le\eta D\). The same argument works for ordered double limits with uniform errors in that order.

## Why it works

**CHECKED.** Divide \(F_T\) by the sum of squared deviations, extending by zero at the blind point. For a fixed window this is bounded and continuous. Pack \(N\sim(1-\gamma)B/[\eta(T+g)]\) windows with gap \(g\). Since \(\sum x_i\le1+\sum_{i<j}x_ix_j\) on the unit cube (successive addition or the first Bonferroni bound), integration costs at most
\[
 I_B+C N T^2e^{-2\eta g}/(1-e^{-2\eta(T+g)}).
\]
Divide by \(B\) and take the large-array limit at fixed \(T,g\). Choose \(g=A\log T\) with \(A>1/\eta\), then send \(T\to\infty,\gamma\downarrow0\).

The paper uses the orthogonal derivative of a twisted unit vector. The differentiated eigen-equation \((1-P_s)\psi=iJ_s\Omega-a_s\Omega\), with commuting self-adjoint \(P_s\) fixing \(\Omega\), turns the two-dip integral into \(\|[P_s,J_t]\Omega\|^2\). A zero of the spectral inner function gives a fixed depth and width of deviation, detected for a set of window centers of length at least \(T-C\).

## Limits

An additive vanishing error per pair may build up over \(N^2\) pairs. The source controls it at finite size. It computes \(D=1/[2\lambda(\pi-\lambda)]\) and uses \(\eta=\lambda/\pi\) in the regime \(0<c<1\). I did not verify its determinant asymptotic, intertwiner bounds or completeness of the orbit parametrization.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a diagnostic.** Try packing response windows in physical energy with an integrated susceptibility bound. First exhibit a uniform two-window estimate and verify that every unwanted mode is seen. A center-neutral mode invisible to the twist invalidates a full-trace inference even if the packing bound is exact.
