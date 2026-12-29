---
name: Separating collision scales before pulling back direction forms
does: Prove absolute integrability of an angular top form even when some vertices collide on a curve and others escape to infinity.
use_when: Pairwise differences can be divided by a positive scale and the integrand depends on their directions.
kind: multiscale
field: Configuration integrals of knots
status: proved
checked: CHECKED by Codex from the scale recursion and a separate two-tree argument below, both by hand
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/configuration-space-integrals-knots.html §§3–4, QL 4.12 and https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/configuration-space-knot-integrals.html §§3–4, QM 2.64, QM 1.10–13
found: 2026-12-28
---

## Statement

PROVED integrability result via CITED sector lemmas. Let \(\gamma:\mathbb R/2\pi\mathbb Z\to\mathbb R^3\) be a smooth embedding. In a finite graph with \(s\) univalent legs and \(t\) trivalent vertices, no edge joins a vertex to itself. Place legs at \(\gamma(\theta_i)\) and the other vertices freely in \(\mathbb R^3\), retaining pairwise distinct positions \(x_i\). For any orientation of the edges put \(u_{ij}=(x_j-x_i)/|x_j-x_i|\). The top form
\[
 \bigwedge_{ij\in E} u_{ij}^*\omega_{S^2}
\]
has finite absolute integral in \(d^s\theta\,d^{3t}x\), also on any prescribed leg order. Here \(\omega_{S^2}\) is normalized area. Indeed \(2|E|=s+3t\). Without legs a nonempty graph gives zero by the common translation direction. The empty graph gives 1.

## Why it works

The source removes one member \(i\) of a closest pair with partner \(p\), retaining a leg in a mixed pair. When reconstructing in reverse, for any earlier \(j\ne p\),
\[
 |x_p-x_j|\le |x_p-x_i|+|x_i-x_j|\le2|x_i-x_j|.
\]
Thus a previously factored difference stays bounded below after adding the new displacement, losing at most a factor two per step. Consecutive scale ratios give smooth coefficients. For \(x_j-x_i=sG\), \(s>0\), the direction is exactly \(G/|G|\). All radial derivatives disappear **before** bounds are taken. See [Factor.lean, lines 301–end](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/Jacobi/Convergence/Factor.lean#L301) and [Integrable.lean, lines 283–385](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/Jacobi/Convergence/Integrable.lean#L283).

**CHECKED alternative with one linear loss.** Let \(N=s+t\ge2,\ s>0\). Work in the complete Euclidean graph on the positions, independently of the diagram.

1. Take a minimum spanning tree on the legs. Separately identify all legs to one root, retaining the lengths and endpoints of the original edges, and take a minimum spanning tree on that multigraph. Undo the identification. The resulting forest has one leg per component. Add the leg tree to get a tree on all vertices.
2. For two vertices at distance \(d\), every forest edge on their path has length at most \(d\). This is the cycle exchange inequality in the contracted tree, with the empty contracted path allowed for two legs. If the path visits two different legs, these legs are at distance at most \((N-1)d\) by going along the two forest segments and the direct edge. Every intervening leg-tree edge is at most that distance by the same exchange argument.
3. Choose \(c>0\) so \(|\gamma(a+\delta)-\gamma(a)|\ge c|\delta|\) for \(|\delta|\le\pi\). This follows by compactness of the continuous divided difference, regularity and injectivity. Use as scales the Euclidean forest lengths and \(c|\delta|\) on leg edges with shortest signed parameter change \(\delta\). Each displacement is its scale times a smooth vector, using the direction on a sphere for a free child, or
\[
 \frac{\operatorname{sgn}\delta}{c}\int_0^1\gamma'(a+v\delta)\,dv
\]
for a leg child. Record each sign and one root angle.
4. Sort the scales with a fixed marker \(L>c\pi\). Use the \(N-1\) ratios of adjacent entries, smaller over larger, as coordinates in \((0,1]\). Leg scales are \(L\) times products of ratios, so all leg positions and divided differences extend smoothly to zero ratios. Free scales above \(L\) may diverge. In **each path sum** divide by its largest scale. Every coefficient is now a product of ratios, and the resulting vector has norm at least \(1/(N-1)\) by step 2.
5. Root angle, ratios and \(t\) directions give \(1+(N-1)+2t=s+3t\) variables. For fixed trees, signs and sorting they reconstruct the configuration, using ordinary polar coordinates off the legs. The inverse reads differences and their ratios. Split circle cuts, sphere charts and ties as necessary, or overcount using finitely many such charts. On each region the normalized path vectors have bounded first derivatives before and after radial projection, by step 4 and compactness of the parameter closure. The pulled-back top form is therefore bounded on a finite-volume domain. Change of variables includes the Jacobian already, so summing the chart integrals proves the claim.

## Limits

The linear loss is for **one normalized difference**. Products of derivatives, chart count and the chord constant remain uncontrolled as graph size or curve geometry changes. A self-intersection can destroy \(c\). The argument does not bound extra radial kernels or construct a manifold with corners. The paper's smooth compactification and all-orders summation were not checked.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, worth testing only for angular numerators in a fixed graph after bulk subtraction. Pull back a two-vertex kernel in four dimensions by \(x-y=r\theta\). A surviving scalar \(r^{-4}\) with nonzero absolute angular integral costs \(\int dr/r\) and rules out this absolute bound. Test the combined numerator before separating diagrams. No all-order estimate or nonabelian suppression follows.
- Higher Bott–Taubes integrals (2026-12-28), CHECKED for the chart estimate. The tree argument works in other Euclidean dimensions with angular sphere forms of the corresponding degree when the wedge is top-dimensional. A boundary identity still needs compatible oriented faces.
