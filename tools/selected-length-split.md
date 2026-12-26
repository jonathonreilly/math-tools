---
name: Covariance splitting after adaptive selection
does: Bounds a selected trilinear average when selection preserves two marginals but can change the joint law.
use_when: A point chooses its own scale and summing unweighted estimates over all possible scales diverges.
kind: multiscale
field: Ergodic theory
status: proved
checked: Codex by hand, density domination, residual Gram trace, weaker marginal assumptions and summability
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-convergence-of-fourfold-ergodic-averages-for-mixing-transformations-October-4-2026/fourfold-ergodic-averages.pdf §5, closure proof after conditioning on length and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-Multiple-Ergodic-Averages-for-Mixing-Transformations-October-4-2026/multiple-ergodic-averages.pdf §4, channel closure proof
found: 2026-12-22
---

## Statement

**PROVED (estimate inside both proofs).** Start with a triple of coordinates of product law \(\mu_1\otimes\mu_2\otimes\mu_3=\mu\). An event \(E\) on the underlying space, probability \(p>0\), preserves the law of the first pair and the law of the third separately. For real \(u_j,v_j,w_j\) on the respective spaces of \(L^2\) norms at most one, \(1\le j\le m\), set \(z_j=u_j\otimes v_j\). Let \(P\) project onto the first \(d\ge1\) eigenvectors of \(\sum_j z_j z_j^*\) in decreasing eigenvalue order, or its entire range if smaller. Then
\[
 \left|\mathbb E\left[\mathbf1_E\,m^{-1}\sum_j u_jv_jw_j\right]\right|
 \le p\,m^{-1}\sum_j\|Pz_j\|_2+\sqrt{p/d}.
\]
The papers preserve all pairs. **CHECKED.** Only the indicated split is used for this inequality.

**PROVED.** For a countable partition into events \(E_{k,c}\) with \(k\ge a\), \(c\) in a fixed finite set, \(m_{k,c}\asymp2^k\), the selected expectation tends to zero as \(a\to\infty\) if the first two families satisfy [tensor packing](tensor-packing.md) uniformly for every fixed \(\eta>0\) with degree \(L(\eta)\), allowing a uniformly bounded initial deletion for that \(\eta\). The functions may be different deterministic lists on different events. All bounds can be applied conditionally on an external parameter with the same hypotheses and uniform constants.

## Why it works

**CHECKED.** The subprobability law on the event has density \(r=\Pr(E\mid\omega_1,\omega_2,\omega_3)\) with \(0\le r\le1\), \(\int r=p\), so \(\|r\|_2\le\sqrt p\). On the projected terms use conditional Cauchy–Schwarz with the unchanged marginals to retain the full factor \(p\). For the rest work under the original product measure. With \(A,B\) the Gram matrices of \((1-P)z_j,w_j\) respectively,
\[
 \left\|m^{-1}\sum_j(1-P)z_j\otimes w_j\right\|_2^2
 =m^{-2}\operatorname{tr}(AB)\le1/d
\]
since \(\operatorname{tr}B\le m\) and \(\|A\|\le m/d\) by the covariance trace. Pair with \(r\).

Choose \(d_m=\lceil(1+\log m)^{3/2}\rceil\). Packing makes the first average \(o(1)\). The sum of residual errors is bounded by \((\sum_{k,c}1/d_{m_{k,c}})^{1/2}=O(a^{-1/4})\). More generally any exponent strictly between 1 and 2 works. This order of choices needs no mixing rate.

## Limits

**CHECKED.** For independent fair signs, conditioning on their product being \(+1\) preserves all pairs but makes the triple product one. A single fixed triple repeated indefinitely violates the packing hypothesis. A selector with one event per integer length can defeat reciprocal-rank summability. The proof gives no uniform rate for the projected term. I did not check the external higher-order mixing theorem used to supply the graphs in the papers.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, open).** On three independent replicas of a block, select an exceptional scale by a statistic independent of the first pair and of the third separately. Test the conditional two-replica marginal against a product of two plaquette characters. A changed marginal kills this version. Even success would require a replica identity for the actual Wilson observable and uniform packing. No such selector or identity has been established.
- **ARGUED • Pointwise multiple averages beyond mixing (2026-12-22, open).** Try sparse selectors on the fibres of a characteristic factor. A nonsummable number of classes per scale would require another estimate.
