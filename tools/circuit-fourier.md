---
name: Circuit-component Fourier orthogonality
does: Uniform even subgraphs on a spherical trivalent dual give an exact isometry for signed geometric sums.
use_when: Random path length is too costly and the weights depend on the mesh but can be fixed before coloring.
kind: algebraic
field: Voronoi percolation
status: proved
checked: Codex, star and area calculations by hand, exact Gram matrices on the tetrahedron and octahedron (finite.py), three-through counts in Lean (reverseCounts)
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/paper.pdf §§2, 8 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/build/sections/01-fields.tex#L10
found: 2026-12-22
---

## Statement

**PROVED.** Independently color the vertices of a fixed finite simple oriented sphere triangulation with two equally likely colors. Dual edges crossing color changes form disjoint circuits. For each such \(L\), delete **all points** of \(L\) from the topological dual. Use one coordinate \((L,C)\) per remaining connected component, retaining isolated open edges. Let \(H(m)_{L,C}=1_{m\in C}\). In disjoint small stars about dual vertices \(t\), put points \(m_j(t)\) on the three spokes in positive cyclic order. With \(\omega=e^{2\pi i/3}\), set \(Z_t=\sum_{j=0}^2\omega^jH(m_j(t))\). For arbitrary coefficients independent of the colors, conditional on the geometry and coefficients,
\[
 \mathbb E\left\|\sum_t a_t Z_t\right\|_2^2=\tfrac34\sum_t|a_t|^2.
\]
The same holds for conjugate stars.

On straight planar triangles index the sides by the **counterclockwise order of the spokes**, choosing any first spoke. Direct each individual side clockwise around the face. Write \(d_{tj}=p_t\omega^j+q_t\bar\omega^j\) for its vector. In particular an equilateral face has \(q_t=0\). For color-independent weights set \(U=\sum g_t p_t Z_t,\ Q=\sum g_t q_t\bar Z_t,\ V=U+Q\). Then
\(\mathbb E\Re\langle V-2Q,V\rangle=\sqrt3\sum_t |g_t|^2\mathrm{Area}(t)\).

## Why it works

**CHECKED.** Color changes are uniform even subgraphs since triangular boundaries generate the primal cycle space and each prescription has two colorings. The expected scalar product of \(H(m),H(n)\) counts expected circuits with odd defects at the two subdivided points. For each circuit toggle a path in its complement when possible. Move the defects out of the two stars. If either star has one occupied port the count is independent of its index. Three ports at both with just one through path give a sum of two single-index terms. Three through paths pair by \(k=\ell-j\bmod3\), so their double Fourier contribution is \(\omega^{-\ell}\sum_j\omega^{2j}=0\). The missing spoke contributes one unit exactly on a nonmonochromatic triangle, of probability \(3/4\).

For the area formula the mixed terms have zero real part and \(|p|^2-|q|^2=4\,\mathrm{Area}/\sqrt3\) by the affine Jacobian. Thus if \(\mathbb E\langle Q-aV,V\rangle=o(1)\), energies are bounded and area mass tends to a positive limit, then \(1-2\Re a>0\) without computing \(a\).

## Limits

**CHECKED.** Direct circuit deletion on the tetrahedral and octahedral sphere triangulations gave the full Gram matrix \((3/4)I\) over all 16 and 64 colorings respectively. The enumeration keeps a separate node for each surviving open edge and uses integer counts of each power of \(\omega\).

On a torus there are homology constraints and general matchings need not reverse order. Color-dependent weights are outside the identity. The paper proves the pairing limit using contour replacement, small-rim estimates and uniform integrability. I did not verify that limit or the full infinite-volume passage.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a direct transfer.** An order-preserving matching of three strands gives Fourier sum three, and higher dimensions permit such routings. A four-dimensional surface expansion needs a different orthogonal decomposition.
- **ARGUED · Cardy universality on random triangulations (2026-12-22), untested.** Condition on the map first. Check the squared diameter sum and nondegeneracy of area in the chosen embedding.
