---
name: Barycentric approximation with a dual energy budget
does: Replace a measure by vertex masses while controlling entropy and the dual optimality defect.
use_when: One can resolve a single majorant but has no common sequence of models resolving all tests.
kind: comparison
field: Kähler geometry
status: proved
checked: CHECKED by Codex by comparing the two dual suprema and integrating the majorant
source: https://mathpreprints.org/HVSQF.DQGGK/ v1 Lemma 4.5 pp. 16–17 and Proposition 5.2 p. 21
found: 2026-12-26
---

## Statement

**PROVED** for the non-Archimedean approximation. **CHECKED** abstract form. Let \(E^\vee(\rho)=\sup_{h\in\mathcal H}(E(h)-\int h\,d\rho)\) and let \(\phi\) attain a finite supremum at probability \(\mu\). Use integrable real tests. A Markov kernel supported on finitely many vertices defines \(Bh(x)=\sum_i b_i(x)h(v_i)\) and \(\nu=\mu B\). Suppose \(Bh\ge h\) for all tests, \(BA\le A\) for a nonnegative integrable cost, and some \(g\) satisfies \(Bg=g\), \(\phi\le g\) at vertices and \(g-\phi\le(A+1)/m\) almost everywhere, \(m>0\). Then
\[
 \int A\,d\nu\le\int A\,d\mu,\qquad
 0\le E^\vee(\nu)-E(\phi)+\int\phi\,d\nu\le (1+\int A\,d\mu)/m .
\]

## Why it works

**CHECKED.** Every dual competitor decreases under the move. Evaluate the old optimizer in the new problem and bound its loss by \(\int(B\phi-\phi)d\mu\le\int(g-\phi)d\mu\). In the paper retraction followed by convex interpolation increases the tests, decreases discrepancy, and fixes the potential of one principalized ideal. The model depends only on that ideal.

A second device transfers convergence to each weighted slope on the same sequence. Split a large multiple of the ordinary slope into the desired slope plus a complementary one using a constant larger than the weight maximum. Both are lower semicontinuous with finite limits at the target. Convergence of the sum forces each limit.

## Limits

The fixed majorant is essential. Affinity on faces alone does not imply invariance off the complex. I did not check the cited resolution, Monge–Ampère inversion or the passage to smooth configurations.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** For positive coarse boundary tests try to dominate one optimizing free-energy potential. Kill if rounding increases an extensive error without a shared cancellation on the two tori. No suitable kernel identified.
