---
name: Adaptive weights from deterministic masks
does: Controls the worst adaptive integral by a count of unresolved cells and a single sum of squared responses.
use_when: A deterministic square estimate is available, but the test chosen after seeing a random path is correlated with it.
kind: bound
field: Critical percolation and random measures
status: proved
checked: CHECKED here, finite-depth bound and summation exponents
source: https://mathpreprints.org/HVZZN.NZZJM/v1.pdf §3, Lemma 3.8, pp. 28–29, equations (3.12)–(3.14)
found: 2026-12-26
---

## Statement

PROVED method, CHECKED finite formulation. On a finite set of tags let \(X_p\) be a finite random family of linear functionals with weights on their supports. Fix deterministic nested partitions through depth \(J\), deterministic \(f\), and constants \(f_D\) for each level-\(j\) cell \(D\). Choose adaptive functions \(w_p\) on the supports. For each \(p\) stop an occupied cell when \(w_p\) is constant on its occupied tags, refining only mixed cells. On a good event require at every stopped cell
\(|w_p-f_D|\le Cr\) on its occupied tags, and at most \(N_j\) stopped cells per \(p\) at depth \(j\). For \(0<s_j\le r\) let
\[
 B_j=\sum_{D,p}\big(|X_p(1_D)|^2+s_j^{-2}|X_p((f-f_D)1_D)|^2\big)
\]
over **all** level-\(j\) cells and labels. On the good event with no mixed terminal cell,
\[
 \max_p |X_p(f-w_p)|\le (C+1)r\sum_{j=0}^J\sqrt{N_jB_j}.
\]

CHECKED extension. Write \(n_{jp},B_{jp}\) for the count and energy of a single label. Then \(\sqrt{N_jB_j}\) may be replaced by \(\max_p\sqrt{n_{jp}B_{jp}}\). There is no need to count the union of visits over labels. The partitions can be fixed conditionally on background geometry. For a good event \(G\), if the expected maximum number of **visited** cells at depth \(j\) on \(G\) is \(\le C_0 h^{-2+c}2^{-cj}\), \(\mathbf E[1_G B_j]\le C_0\), \(c>0\), then for \(u>0\)
\[
 \Pr(\max_p|X_p(f-w_p)|>u)\le\Pr(G^c)+C_0h^{-2+c}2^{-cJ}
 +\frac{(C+1)C_0r h^{-1+c/2}}{u(1-2^{-c/2})}.
\]

## Why it works

CHECKED. Split around \(f_D\) on each stopped cell. Apply Cauchy–Schwarz over the selected cells before enlarging the squared sum to all deterministic masks and all labels. Thus the maximum has no further price. Taking expectation on success replaces each product by \(\sqrt{\mathbf E N_j\,\mathbf E B_j}\), without independence. A mixed cell at the terminal depth forces at least one visit there. Markov’s inequality for that visit and separately for the sum on success gives the probability bound. The label-wise refinement follows by delaying both maxima until after Cauchy–Schwarz within a single label. In the paper \(\mathbf E B_j=O(1)\), \(\mathbf E N_j=O(h^{-2+c}2^{-cj})\) and \(r=h^{1-\kappa}\), giving \(O(h^{c/2-\kappa})\) when \(0<\kappa<c/2\). Choose finite depth at fixed \(h\) before taking the mesh limit.

## Limits

CITED earlier use in the library’s mixed-atoms entry, [Voronoi percolation, §7](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/paper.pdf). In that setting a mixed cell requires two departures to distant pins and a further outer arm. Without a positive exponent the geometric sum can grow with depth. The geometric near-return and Bessel inputs in the application are unchecked. A bound per label is insufficient. Refining deterministic cells by membership in every possible cutoff ball is safe only if the resulting counts remain controlled.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Try replacing data-dependent loop masks on a separator by a predetermined dyadic family, summing squared Peter–Weyl coefficients before selecting the path. Test the all-label sum in the Wilson measure and count mixed parents at a single refinement scale. If an area count has no saving, or if comparison with Haar brings a growing density factor, this loses uniformity.
- Planar percolation universality (2026-12-26) — ARGUED. This separates the adaptive-test problem from the required arm exponents. It does not identify a conformal limit.
