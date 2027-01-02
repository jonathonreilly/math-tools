---
name: Circuit-component Fourier orthogonality
does: Turn color-independent triangle sums into an exact isometry and bound rectangle aspect ratios from a probable separating circuit.
use_when: Random path length is too costly and the weights depend on the mesh but can be fixed before coloring.
kind: algebraic
field: Voronoi and periodic planar percolation
status: proved
checked: CHECKED the toggle, cyclic pairings, cutoff choice and aspect bound by hand (assistant). Prior finite enumeration and Lean checks cited only.
source: https://mathpreprints.org/TWDHJ.LXRFG/v1.pdf §2.1, Lemmas 2.2–2.3 and Proposition 2.4, pp. 3–5, Corollary 2.6, Lemmas 2.7 and 2.12, pp. 9–11 · Prior library source at https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/paper.pdf §§2, 8 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cardys-formula-for-critical-Poisson-Voronoi-percolation-September-23-2026/build/sections/01-fields.tex#L10
found: 2026-12-26
---

## Statement

**PROVED.** Independently color the vertices of a fixed finite simple oriented sphere triangulation with two equally likely colors. Dual edges crossing color changes form disjoint circuits. For each such \(L\), delete **all points** of \(L\) from the topological dual. Use one coordinate \((L,C)\) per remaining connected component, retaining isolated open edges. Let \(H(m)_{L,C}=1_{m\in C}\). In disjoint small stars about dual vertices \(t\), put points \(m_j(t)\) on the three spokes in positive cyclic order. With \(\omega=e^{2\pi i/3}\), set \(Z_t=\sum_{j=0}^2\omega^jH(m_j(t))\). For arbitrary coefficients independent of the colors, conditional on the geometry and coefficients,
\[
 \mathbb E\left\|\sum_t a_t Z_t\right\|_2^2=\tfrac34\sum_t|a_t|^2.
\]
The same holds for conjugate stars.

On straight planar triangles index the sides by the **counterclockwise order of the spokes**, choosing any first spoke. Direct each individual side clockwise around the face. Write \(d_{tj}=p_t\omega^j+q_t\bar\omega^j\) for its vector. In particular an equilateral face has \(q_t=0\). For color-independent weights set \(U=\sum g_t p_t Z_t,\ Q=\sum g_t q_t\bar Z_t,\ V=U+Q\). Then
\(\mathbb E\Re\langle V-2Q,V\rangle=\sqrt3\sum_t |g_t|^2\mathrm{Area}(t)\).

**Aspect ratio.** PROVED in Lemma 2.12. Here is a sufficient form. Let $m\ge n>0$, with a planar portion containing $[-7m,7m]\times[-7n,7n]$, triangle diameters at most $d\le n/100$ and areas at least $a>0$. Suppose with probability at least $p>0$ a label gives a positively oriented simple rim enclosing $[-1.9m,1.9m]\times[-1.9n,1.9n]$ inside $[-6.1m,6.1m]\times[-6.1n,6.1n]$. Require its coordinate $V_P(f)$ to equal the sum of directed edges weighted at points of distinct adjacent triangles, for every deterministic test supported in the planar portion. Then $m/n\le \max(2C_2,4C_4/p)$ with constants below.

## Why it works

**CHECKED.** Color changes are uniform even subgraphs since triangular boundaries generate the primal cycle space and each prescription has two colorings. The expected scalar product of \(H(m),H(n)\) counts expected circuits with odd defects at the two subdivided points. For each circuit toggle a path in its complement when possible. Move the defects out of the two stars. If either star has one occupied port the count is independent of its index. Three ports at both with just one through path give a sum of two single-index terms. Three through paths pair by \(k=\ell-j\bmod3\), so their double Fourier contribution is \(\omega^{-\ell}\sum_j\omega^{2j}=0\). The missing spoke contributes one unit exactly on a nonmonochromatic triangle, of probability \(3/4\).

For the area formula the mixed terms have zero real part and \(|p|^2-|q|^2=4\,\mathrm{Area}/\sqrt3\) by the affine Jacobian. Thus if \(\mathbb E\langle Q-aV,V\rangle=o(1)\), energies are bounded and area mass tends to a positive limit, then \(1-2\Re a>0\) without computing \(a\).

**Aspect ratio.** CHECKED. Take $f=\phi(x/m)\psi(y/n)$, smooth, with $\phi$ supported in $(-1.5,1.5)$ of integral one and $\psi$ supported in $(1.5,6.5)$ equal to one on $[1.8,6.2]$. Green's theorem gives $\oint_P f\,dx=-m$ since the increasing transition is inside and the decreasing transition outside. All triangles used on the rim where the test can matter lie in $[-1.6m,1.6m]\times[1.85n,6.15n]$. Thus only the derivative at scale $m$ enters the sampling error. At most $14mn/a$ triangles cost $\|\phi'\|_\infty d^2/m$ each. Hence $|V_P|\ge m-C_2 n$ with $C_2=14\|\phi'\|_\infty d^2/a$. The isometry for both star orientations and $|p_t|^2+|q_t|^2\le4d^2$ give $E\|V\|^2\le C_4mn$, $C_4=96 d^2\|\phi\|_\infty^2\|\psi\|_\infty^2/a$. Compare with $p m^2/4$ when $m\ge2C_2n$. The source obtains $p\ge c^8$ from two disjoint circuit events built with four crossings each and then a separating rim.

## Limits

**CITED earlier checks.** Direct circuit deletion on the tetrahedral and octahedral sphere triangulations gave the full Gram matrix \((3/4)I\) over all 16 and 64 colorings respectively. The enumeration keeps a separate node for each surviving open edge and uses integer counts of each power of \(\omega\).

On a torus there are homology constraints and general matchings need not reverse order. Color-dependent weights are outside the identity. The paper proves the pairing limit using contour replacement, small-rim estimates and uniform integrability. I did not verify that limit or the full infinite-volume passage. I checked the aspect estimate given a rim. I did not audit the periodic graph gluing.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a direct transfer.** An order-preserving matching of three strands gives Fourier sum three, and higher dimensions permit such routings. A four-dimensional surface expansion needs a different orthogonal decomposition.
- **ARGUED · Cardy universality on random triangulations (2026-12-22), untested.** Condition on the map first. Check the squared diameter sum and nondegeneracy of area in the chosen embedding.
