---
name: Brunn–Minkowski deficit from a visible facet
does: Lower-bounds logarithmic midpoint volume gain by the squared change of a centroid-to-facet distance.
use_when: A global translation is free but boundary deformations change where the bulk sits relative to exposed constraints.
kind: bound
field: Convex geometry
status: proved
checked: CHECKED by Codex by integrating normalized slice quantiles and verifying the explicit constant and translation null direction. No independent proof of the lattice sparse-box estimates.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Uniform-real-Lipschitz-surfaces-on-the-triangular-lattice-October-6-2026/paper.pdf §3, proof of the triangular block deficit, projected quantiles
found: 2026-12-22
---

## Statement

**PROVED.** Let \(K_-,K_+\) be positive-volume compact convex bodies in \(\mathbb R^m\), and measurable \(K\) contain \((K_-+K_+)/2\). In a fixed unit direction \(u\) both projection widths are at most \(A\). The upper supporting faces perpendicular to \(u\) have \((m-1)\)-area at least \(c_0>0\) times the respective volume. Write \(m_\pm\) for centroids, \(b_\pm=\max_{K_\pm}u\cdot x\), \(g_\pm=b_\pm-u\cdot m_\pm\), and \(C=\max(A,c_0^{-1})\). Then
\[
 \log\frac{|K|}{\sqrt{|K_-||K_+|}}
 \ \ge\ \frac{(g_+-g_-)^2}{8C^2+A^2}.
\]

## Why it works

**CHECKED.** Let \(f_i,q_i\) be the normalized slice density and quantile in the chosen direction. If \(f_i(q_i(p))<c_0\), log concavity and the top slice imply every density to its left is at most this value. Hence \(p\le A f_i(q_i(p))\). Otherwise \(q_i'\le1/c_0\). In either case \(q_i'(p)\le C/p\) almost everywhere.

Use Brunn–Minkowski (CITED) on parallel slices paired at equal quantile and change variables by their midpoint. The volume ratio is at least
\[
 \int_0^1 \frac{q_-'+q_+'}{2\sqrt{q_-'q_+'}}\,dp
 \ge 1+\frac1{8C^2}\int_0^1 p^2(q_-'-q_+')^2\,dp .
\]
Subtract 1 and rationalize the two square roots for the last inequality. Now \(g_i=\int_0^1 p q_i'(p)\,dp\). Cauchy–Schwarz and \(\log(1+x)\ge x/(1+x)\) give the result since \(|g_+-g_-|\le A\).

**PROVED application.** For polytope fillings with opposite shell perturbations, expose one facet per edge of a connecting path while keeping other inequalities slack. Use the *same two centroids* for every direction. Differences of the gaps along the path telescope to the difference of the boundary perturbations, with the normal-vector length accounted for. Scale down the perturbation first to retain the facets and use log volume concavity to return to full size.

## Limits

Translating a body changes both endpoint and centroid equally. A rounded cap with zero facet area gives no certificate. In growing dimension a lower bound on facet area divided by volume must be supplied uniformly or the constant can vanish.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** For a proposed convex lift of a block conditional law, test two boundary values and a single exposed constraint with a uniform slice fraction. Compact group multiplication and nonuniform Wilson density are outside the hypotheses. Tangent Gaussian convexity alone would also apply to the abelian theory.
- **Quantitative Brunn–Minkowski stability · ARGUED.** Try networks of exposed directions for polytopes with controlled face ratios. The estimate measures one directional discrepancy. Controlling distance to homothety would require additional directions and a stability argument.
