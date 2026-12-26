---
name: Charging an observed tube radius to its code length
does: Transfer fixed-radius average bounds to a radius chosen after seeing the projection, without inserting a supremum inside the average.
use_when: A density pays for a singular affine height but the preferred height depends on a fresh random matrix.
kind: comparison
field: Information theory and integral geometry
status: proved
checked: CHECKED here by a conditional density-ratio proof, direct radial integration and a failure example for uncontrolled selection. No audit of the streaming endpoint.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Posterior-replicas-and-conditional-information-in-Gaussian-regression-September-27-2026/paper.pdf §5 Shared data and distance-bin comparisons, projected height bins and the fixed mixture before averaging
found: 2026-12-22
---

## Statement

PROVED · In the paper's fixed-mixture step, \(Y\mid A\) has density \(g_A\). For each integer \(j\) an observed nonnegative \(X_j\) satisfies
\[
 \mathbb E[X_j\mid A,Y]\le C_A a_{A,j}(Y),\qquad 0<C_A<\infty,
\]
where \(a_{A,j}\) is a probability density chosen from \(A,j\) alone against the same reference. For a selected integer \(J\) and fixed positive weights \(\sum_j\pi_j=1\), the resulting estimate is
\[
 \mathbb E\log X_J\le \mathbb E\log(C_A g_A(Y))+\mathbb E[-\log\pi_J].
\]
Assume finite expectations of \(|\log(C_A g_A(Y))|\) and the code length, with \(\log0=-\infty\). CHECKED · This statement holds also for a countable index set and weights depending measurably on \(A\), requiring positive weight on the realized index almost surely. The best such code term is \(H(J\mid A)\). Densities and all random selections are jointly measurable.

PROVED · Concrete tube input. For a fixed probability \(P\) on the unit sphere in \(\mathbb R^d\), assume \(Y\mid A\) has the pushforward density of \(P\) by the \(k\times d\) matrix \(A\), with positive operator norm. Let \(F\) be a random affine \(h\)-plane contained in \(As=Y\). Take an independent \(p\times d\) standard Gaussian matrix \(B\) and \(m=p-h\ge2k\), \(k\ge1\). Put
\[
 X_j=2^{-kj}P\{s:\operatorname{dist}(Bs,BF)\le\sqrt m\,2^j\},\quad
 C_A=v_k(4\|A\|_{\rm op})^k\,m/(m-k)
\]
with \(v_k\) unit ball volume. Then the preceding fixed-index hypothesis holds. A bin selected from a new point's projected distance may be used even though the tube masses use the same \(B\).

## Why it works

CHECKED · Divide the fixed-index estimate by \(C_Ag_A(Y)\) on its almost sure positive support and integrate over \(Y\). Each ratio has conditional mean at most one given \(A\). Average with the code weights, keep just the selected summand, then apply Jensen to the log. The paper instead mixes the reference densities first and uses nonnegative KL. Either argument preserves the original label law.

For fixed \(s,F\), the perpendicular Gaussian residual has length distributed as \(\operatorname{dist}(s,F)\chi_m\). Its small-ball probability is bounded by \(\min(1,(4\,2^j/\operatorname{dist}(s,F))^m)\) by the Gaussian density at zero. Since \(\|As-Y\|\le\|A\|\operatorname{dist}(s,F)\), the \(P\)-integral is at most \(g_A\) convolved at \(Y\) with \(\min(1,(\beta/\|\cdot\|)^m)\), \(\beta=4\,2^j\|A\|\). Radial integration gives kernel mass \(v_k\beta^k m/(m-k)\). Normalizing gives the required \(a_{A,j}\), independent of the actual plane.

PROVED · For a point at height \(\rho>0\) above the predecessor span and independent of the fresh matrix, take \(J=\lceil\log_2(\rho\chi_m/\sqrt m)\rceil\) using the observed residual. Jensen gives \((\log2)\mathbb E J\le\mathbb E\log\rho+\log2\). With \(\pi_j=2^{-|j|}/3\), code cost is \(O(1+\mathbb E|\log\rho|)\) by the same lower-tail bound and the second moment. Undoing \(2^{-kJ}\) recovers the height term in [replica loss](replica-loss.md). The bin inequality for projected mutual information also pays the entropy of the bin.

## Limits

An uncontrolled adaptive choice can lose everything. CHECKED · For \(Y\) uniform on \(n\) points, \(A\) fixed and \(X_j=n1_{\{Y=j\}}\), the reference densities are point masses with \(C_A=n\) against counting measure. Every fixed expectation is one while \(J=Y\) attains the full \(\log n\) charge. A projected dimension at most \(k\) leaves a nonintegrable radial tail on the full label space.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct transfer of the Gaussian estimate. For an adaptively selected blocking radius, normalize each certified positive term by a common seam density before applying a conditional code. Reject if the density itself was fitted at the realized seam or the code entropy grows without a uniform allowance. Untested.
