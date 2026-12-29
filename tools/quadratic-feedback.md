---
name: One-bit feedback for quadratic prediction
does: Increase the leading predicted variance by tilting the second sampling batch using a sign from the first batch.
use_when: The target is even and its leading response to sparse observations is a distance kernel on pairs.
kind: construction
field: Statistical decision theory and critical Ising fields
status: conditional
checked: Codex checked the tilted coefficient, the eventwise comparison and a finite-sample variant by conditioning. The spin profile is an assumption.
source: https://doi.org/10.5281/zenodo.25646428 §§9, 11–12, pp. 13–18, especially Lemma 12.1 and the two batches
found: 2026-12-26
---

## Statement

PROVED under a comparison hypothesis. Use \(m\) even, \(m\to\infty\), positions in the unit ball of \(\mathbb R^3\), \(H(x,y)=|x-y|^\alpha,\ \alpha>0\). Let \(\nu\) be invariant under reflection in \(x_1=0\), \(s^2=\int x_1^2d\nu>0\). Draw the first half independently from \(\nu\). The second half will use one of \(\nu_j=(1+j\epsilon x_1)\nu,\ j=\pm1,\ 0<\epsilon<1\). Write \(J(\eta)=\iint H^2\,d\eta\,d\eta\) also for signed measures. In each fixed branch the reference experiment has the same locations and independent fair signs \(\xi_i\). Put
\[
 F=\frac{c\lambda}{m}\sum_{i<k}H(x_i,x_k)\xi_i\xi_k,\quad c,\lambda>0.
\]
The actual answers can be dependent. For a centered square-integrable target \(T\), assume each fixed branch has
\[
 \left|E[1_A(2TF-F^2)]-E_*[1_A F^2]\right|\le\delta
\]
for every first-batch event \(A\), with the corresponding reference expectation \(E_*\). Require the first-batch law to be common and the experiment to permit independent sampling of the future design given the selected bit, with the same conditional answer law as in that fixed branch.

Choose \(j=-\operatorname{sign}((\sum_{\rm first}\xi_i)(\sum_{\rm first}x_{i1}\xi_i))\) with either tie rule. For the observed record \(\mathcal H\),
\[
 \frac{\|E[T\mid\mathcal H]\|_2^2+2\delta}{c^2\lambda^2}
 \ge J(\nu)/2+\epsilon L/4+\epsilon^2 J(x_1\nu)/8+o(1),
\quad
 L=-\frac4{\pi s}\int y_1\left(\int H(x,y)d\nu(x)\right)
 \left(\int x_1H(x,y)d\nu(x)\right)d\nu(y)>0 .
\]
Thus the gain against the untilted reference coefficient is linear for small tilts. To beat every fixed design also requires a matching upper bound and a sufficiently small comparison error.

## Why it works

CHECKED. Complete the square to lower-bound predicted variance by \(E(2TF-F^2)\). Apply the comparison twice, **inside** the branch events. In the second signs, the first-only, mixed and second-only terms have distinct degrees. The outer terms cost \(J(\nu)/8\) and \([J(\nu)+\epsilon^2 J(x_1\nu)]/8\) in the limit, since reflection cancels the linear change. The mixed term contributes a quarter of the selected integral of \(A(y)^2\), where \(A(y)=(m/2)^{-1/2}\sum_{\rm first}\xi_i H(x_i,y)\). For fixed \(y\) this tends jointly with the two standardized sign sums to a Gaussian triple. The latter two limits \(U,V\) are independent standard normals. The covariances with \(A\) are the two inner integrals in \(L\), the second divided by \(s\). Only the cross term survives multiplication by \(-\operatorname{sign}(UV)\), giving \(-2E|UV|=-4/\pi\) times their product. Bounded fourth moments justify integration. Reflection pairs opposite \(x_1\)'s, making the second integral strictly opposite in sign to nonzero \(y_1\).

CHECKED finite variant. Choose the bit as the sign of \(\int y_1 A(y)^2d\nu(y)\) instead. This maximizes the mixed term for each realized first batch under the reference law, leaving the other two expected terms unchanged. It can only improve the same lower bound and needs the same two comparisons.

## Limits

The paper obtains its eventwise error for bounded sampling densities via a Walsh expansion of the ordinary and target-weighted answer laws, with quadratic leading term and controlled higher degrees. It assumes strong spatial estimates, including the separated two-spin profile. It approximates the maximizing sphere or antipodal law by fixed bounded densities before taking the weak-signal limit. An unconditional mean-square comparison can fail under branch selection. I did not verify the global optimality proof for all fixed lists.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct gap use. A second round of boundary probes might expose dependence missed by fixed probes. First measure the reflected two-probe coefficient. If it is flat the proposed linear gain vanishes. A better lower bound on recovered variance does not bound the unobserved spectrum.
- Adaptive estimation of an even critical observable (2026-12-26) ARGUED. The key open input in the proposed Ising application is the assumed spatial profile. Test the exponent against separated and nearly coincident sites before using the prediction claim.
