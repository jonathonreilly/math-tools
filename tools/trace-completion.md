---
name: Sharp trace completion from one compressed moment
does: Bounds the full excited trace at every later time using only a finite compression and the total trace at the earlier time.
use_when: The second Gram eigenvalue is accessible, but weight outside the probes could hide a slow mode.
kind: decay-and-gaps
field: Spectral theory and constructive field theory
status: conditional
checked: CHECKED here by min–max and convexity, finite integer power comparison and calibration in Lean 4.37.1
source: https://mathpreprints.org/LXLMB.XRCJJ/v1.pdf §3 pp. 15–17 for the Gram idea only, completion derived here
found: 2026-12-26
---

## Statement

CHECKED synthesis. The paper does not state this theorem. Let \(X\) be a positive semidefinite trace-class operator of trace one, and \(P\) an orthogonal projection of positive finite rank \(N\). Write \(k_i\) for the decreasing eigenvalues of \(K=PXP\) with zeros appended, \(\delta=1-\sum_i k_i\). Suppose \(k_1>k_2+\delta\). For every real \(p\ge1\),
\[
 \frac{\mathrm{Tr}\,X^p}{\|X\|^p}-1
 \ \le\ 
 \left(\frac{k_2+\delta}{k_1}\right)^p+
 \sum_{i\ge3}\left(\frac{k_i}{k_1}\right)^p.
\]
The bound is attained for any such \(K\) with at least one spare dimension. Thus it gives the exact worst case among all positive semidefinite completions with these data. For a nonzero positive semidefinite transfer \(T\), use \(X=T^{2t}/\mathrm{Tr}\,T^{2t}\) when this trace is finite, and \(p=D/(2t)\). No divisibility is needed.

## Why it works

CHECKED. By min–max the ordered eigenvalues \(x_i\) of \(X\) obey \(x_i\ge k_i\). The total increment is \(\delta\). Keep the denominator at its lower bound \(k_1^p\). Move the excess \(d_i=x_i-k_i\) from each \(i\ge3\) to the second eigenvalue starting at \(x_2\). For \(b\ge a\ge0\), the gain \((b+d)^p-b^p\) is at least \((a+d)^p-a^p\) by convexity. Apply to finite prefixes and take increasing limits. Allowing the unused first increment as well gives the displayed bound.

For sharpness diagonalize \(K\) on the probes. Replace the term \(k_2 e_2 e_2^*\) by \(vv^*\) where \(v=\sqrt{k_2}e_2+\sqrt\delta\,u\) for a unit vector \(u\) in the complement. For rank one simply add \(\delta uu^*\). Compression is unchanged and the new second eigenvalue is exactly \(k_2+\delta\). When \(k_1\le k_2+\delta\) and arbitrarily many hidden dimensions are allowed, one can make a double top by spending \(k_1-k_2\) in the same construction and distributing the remainder in pieces of size at most \(k_1\). If \(k_1=0\) use two equal hidden atoms.

CHECKED calibration. With retained spectrum \((5,2,1)/10\) and missing mass \(2/10\), the worst excited trace is \((4/5)^p+(1/5)^p\). It first reaches \(1/3000\) or less at integer \(p=36\). Bounding all excitations by a single ratio times the first moment fails there. [Completion.lean](../work/2026-12-25/b18/Completion.lean) checks the finite power transfers, summation and numerical comparisons.

**CHECKED refinement for symmetry sectors.** Suppose \(X\) splits as a finite orthogonal sum of reducing sectors of traces \(w_\eta\), and all probes are in sector 0. In the displayed bound replace \(\delta\) by \(\delta_0=w_0-\sum_i k_i\) and add \(\sum_{\eta\ne0}(w_\eta/k_1)^p\). Require \(k_1>\max(k_2+\delta_0,\max_{\eta\ne0}w_\eta)\). Apply the same proof in sector 0 and bound each other power sum by its total mass to that power. This is sharp if the hidden dimension in sector 0 is available and each other sector admits a rank-one completion when its mass is positive. The older library entry *sector-caps* prices twisted powers using caps and a long lower bound. Here the lower bound and the distribution of already observed eigenvalues come from the same short compression.

## Limits

Extremality is over unrestricted positive semidefinite completions. Spatial locality, pointwise kernel positivity or a second compressed moment can exclude the extremizer. For the tilted example in [the two-time test](two-time-gram.md) the unnormalized second moment has \(k_1=16/25,\ k_2=1/4,\ \delta=9/25\) before dividing all three by \(5/2\). Its worst ratio \(61/64\) fails at \(p=25/2\), while the two-time test succeeds. The result also differs from the library’s compressed-trace test, which can use a discarded probability at the target time.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED reduction, ARGUED application, open. Calculate \(K\) from within- and between-label Hellinger affinities of opposite slices as in [coverage](../coverage/2026-12-25.md). Try bounding the weighted within-label loss \(\delta\) first. If it swallows the compressed gap, these data alone cannot certify small excited trace. Add a second time or constrain the hidden space. The sector refinement passes a positive sixteen-state example that defeats the pooled tests. See [the example](../coverage/2026-12-25.md) and [finite checks](../work/2026-12-25/b18/Sectors.lean). No cutoff-uniform estimate is known here.
- Spectral inference (2026-12-26) — CHECKED. The extremizer tests claims made from an incomplete covariance matrix with a measured total variance.
