---
name: A common high mode for mixed plaquette weights
does: Turn uniform growth on a complex curve into one invariant direction missed by every low cutoff, then amplify the loss on separated blocks.
use_when: Different boundaries can shift or reverse individual Fourier coefficients, but every positive mixture retains a faster common exponential.
kind: bound
field: Lattice gauge theory
status: proved
checked: CHECKED by Codex by hand for the two contour deficits, separation and cross term. No kernel replay of the SU(3) proof.
source: https://doi.org/10.5281/zenodo.25656942 §§5–6, pp. 8–12, Thm 5.1 and Lemma 6.1
found: 2026-12-26
---

## Statement

PROVED. On four copies of SU(3) with probability Haar measure put \(u(g)=\Re\operatorname{tr}(g)/3\). Fix \(\beta>0\), \(a=(\beta/2,\beta/2,\beta/2,\beta)\). Allow arbitrary \(A_{ir}\in SU(3)\) and set
\[
 D_A(g)=\exp\{\tfrac\beta2 u(g_1g_2g_3g_4)+\sum_{i,r=1}^4a_r u(g_i A_{ir})\}.
\]
Let \(\Pi_n\) keep both matrix indices of every irrep \(p+q<n\) on **each** link, \(n\ge1\) integral. Some real continuous unit vector \(h\in\ker\Pi_n\), invariant under \(g_i\mapsto k_i g_i k_{i+1}^{-1}\) cyclically, satisfies \(\inf_A\langle h,D_A\rangle\ge\sigma>0\). For large n one can take
\[
 \log\sigma=-n\log n+(1+\log(\beta/6))n-C_\beta n^{7/8}\log n .
\]
With \(\ell=e^{-21\beta/4}, U=e^{21\beta/2}\), decrease \(\sigma\) to at most \(\ell^2/(4U)\). There is an operator \(M\ge\Pi_n\) with
\(0\le \langle D_A,MD_B\rangle/\langle D_A,D_B\rangle\le1-\ell^2\sigma^2/U^4\)
for **all** A,B.

## Why it works

PROVED. Restrict every convex mixture to \(g_i=\mathrm{diag}(z,z^{-1},1)\). Its continuation factors into \(e^{\alpha(z^4+z^{-4}+1)}G(z)\), \(\alpha=\beta/6\). On the unit circle G is positive and bounded below, on radius R ≥ 1 its log modulus is at most \(C_\beta R\). The angular mean of that logarithm is even and convex in log radius by reflection and subharmonicity. Hence somewhere on \(|\arg z|\le w\) it is at least \(-C'_\beta R/w\).

Take \(\delta=n^{-1/8}, w=\delta/20, s=1+\delta, v=1+2\delta, r_t=(nt/\alpha)^{1/4}\). At \(r_s\) the log modulus of the product reaches \(ns-n\delta^2/20-O_\beta(n^{3/8})\). Bound terms \(j\le4n\) by Cauchy on \(r_1\), and \(j\ge\lceil4nv\rceil\) on \(r_v\). CHECKED. The losses relative to ns are n times \(s-1-\log s\) and \(s-v-v\log(s/v)\), both ≥ \(\delta^2/4\) for \(\delta\le1/2\), up to \(O_\beta(n^{1/4}+\log n)\) in the exponents. A surviving coefficient exceeds the stated scale after division by \(r_s^{4nv}\).

PROVED. Taylor truncate at 3n on the real group first. The sup error is \(e^{-3n\log n+O_\beta(n)}\). Evaluation on that four-link band costs \(O(n^{16})\) in Haar norm by its dimension and translation symmetry. The low band cannot supply \(j>4n\). Thus the convex hull projected to \(\Pi_{3n+1}-\Pi_n\) stays away from zero. CHECKED. Its nearest point y satisfies \(\langle y,D_A\rangle\ge\|y\|^2\) by one-sided differentiation and is invariant by uniqueness. Normalize y. This exchanges the varying coefficient for a **single** separator.

For \(t=\sigma/U\) take \(M=I-t(h1^*+1h^*)+t^2 11^*\). CHECKED. Subtracting \(\Pi_n\) leaves the projection off the low space and h, plus \((h-t1)(h-t1)^*\). Both cross terms save at least \(t^2\langle1,D_A\rangle\langle1,D_B\rangle\) each. The cap keeps the result nonnegative even for different sides.

## Limits

PROVED. In the reflection representation, on m plaquettes with disjoint boundaries and no plaquette meeting two boundaries, the vacuum probability of retaining all links is at most \((1-\ell^2\sigma^2/U^4)^m\). Condition on the exterior, factor the local ratios and then average. Tensor order uses disjoint blocks. Operator positivity alone would give no sign for a mixed matrix element. The result concerns fixed β. Neither the onset n nor the loss is uniform in β. CHECKED only the indicated steps, including the need to use a finite band before evaluating on a null curve.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, diagnostic only. Test a fixed-representation truncation on SU(2) using the diagonal circle and \(\alpha=\beta/4\). The central degree four still beats exterior degree one. Kill a proposed uniform obstruction if \(m\ell^2\sigma^2/U^4\) vanishes on the prescribed meshes. The fixed-β statement alone cannot decide that limit or separate U(1).
