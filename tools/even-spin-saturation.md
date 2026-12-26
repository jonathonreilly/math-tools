---
name: Integral reflection schedules for even spin groups
does: Recovers an unscaled tensor invariant from a dilated one under the type D root-lattice congruence.
use_when: Real moment feasibility is easier than integral occurrence, especially for spin weights or long common zero tails.
kind: local-to-global
field: Representation theory and moment geometry
status: proved
checked: Codex by hand, endpoint balance, area variation, column perturbation and zero-padding, excluding the full knot case analysis
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026.pdf §1 main theorem, §§2–4 schedules, §5 columns, §6.5 completion
found: 2026-12-22
---

## Statement

**PROVED (paper's theorem).** For \(G=\operatorname{Spin}(2n,\mathbb C), n\ge2\), let \(\lambda,\mu,\nu\) be dominant integral weights with \(\lambda+\mu+\nu\in Q(D_n)\). In orthonormal coordinates the entries of each weight are all integers or all half-odd-integers, \(x_1\ge\cdots\ge x_{n-1}\ge|x_n|\), and \(Q\) consists of integral vectors of even sum. For any **positive integer** \(N\),
\[
 (V_\lambda\otimes V_\mu\otimes V_\nu)^G\ne0
 \quad\Longleftrightarrow\quad
 (V_{N\lambda}\otimes V_{N\mu}\otimes V_{N\nu})^G\ne0.
\]

**PROVED (usable certificate, §5).** Put \(\xi=\nu^*\), the dominant translate of \(-\nu\). Concatenate straight segments of fundamental-weight increments from \(0\) to \(\mu\) to make \(\eta\). Seek a continuous path \(y\) from \(\lambda\) to any Weyl translate of \(\xi\) with \(y'=w\eta'\) between finitely many ordered switches, \(w\) an even signed permutation. At a switch at \(t\) change \(w\) to \(s_\beta w\) for a signed root \(\beta=\pm e_i\pm e_j,\ i\ne j\), with
\[
 y(t)\cdot\beta\ge0,\qquad -\beta\cdot w\mu\ge0,\qquad
 m=-\beta\cdot w\eta(t)\in\mathbb Z .
\]
Coincident switches are read in order. Such a path suffices for occurrence, with no saturated Bruhat chain required at each switch.

## Why it works

**PROVED.** From a dilated invariant obtain a zero-sum triple in the compact coadjoint orbits and divide by \(N\). When the moving weight has at most one zero, maximize \(\int_0^1\rho\cdot x(t)\,dt\) for regular dominant \(\rho\) on folded decreasing paths, using regular approximants. **CHECKED.** Moving jump times in a dependence of unfolded velocity differences fixes the endpoint. On a fixed ordering with affine jump times the second derivative is \(\sum\rho\cdot(v^+-v^-)(t')^2\), positive for a genuinely moving downward jump. The paper proves admissibility under folding and uses exposed flag-polytope edges to get cover reflections. Generically this gives a root basis. The identity \(y=\lambda+w\eta-\sum_{\rm past}m_i\beta_i\) follows by cancellation at every switch.

**PROVED.** After reduction the arithmetic obstruction consists of two odd unbalanced signed components. A [strict spectral comparison](spectral-profile-rigidity.md) forces more initial than terminal inversions after ties are charged. At simultaneous switches the paper corrects the count on double ties by tracking the portion of each cycle already used. A decrease supplies a local join or contradicts minimality. The [half-relation](half-root-relation.md) and rank-two reorderings then reach integral coefficients.

**PROVED.** Fold again for the certificate. Minuscule columns have no effective interior switch. Exterior columns can only switch at the midpoint since the root pairing has magnitude at most two. A determinant times a power of a skew pairing gives a covector invariant on common walls. **CHECKED.** To keep its evaluation nonzero, the paper perturbs equal-position block weights by \(1+t^{s_B}\), with larger exponents at larger positive positions. After scaling the positive-sign rows and columns by \(t^{-s_B}\) and changing signs on the zero tail, the matrix on flipped axes tends to \(\left(\begin{smallmatrix}-2A&B\\-B^T&0\end{smallmatrix}\right)\). Nonsingularity follows from that of the same matrix with \(A\) instead of \(-2A\) by rescaling the second kernel coordinate. [Flag composition](flag-composition.md) retains nonvanishing on the Cartan summand.

**PROVED.** If every label has at least two zero coordinates, choose the moving one with largest support \(r\). For \(r>0\) a [module test](preprojective-tensor-test.md) and [Jordan doubling](balanced-jordan-doubling.md) give smaller-rank occurrence in \(D_{r+1}\) at \(2N\). Divide the **real moments** by \(2N\), construct the unscaled schedule for the restricted original increments and pad it with zeros. **CHECKED.** Even sign changes remain even and all root pairings are unchanged. The restricted increments need only be dominant. At \(r=0\) all labels are trivial. Conversely take tensor powers of flag vectors on which the invariant is nonzero.

## Limits

**CHECKED.** Rational shrinking is invalid. At \(n\ge4\), three copies of \(2e_1\) admit the triangle contraction of traceless symmetric tensors, whereas three copies of \(e_1\) violate the central congruence. The theorem concerns existence, not uniform coefficient size. **CITED.** The geometry of symmetric-space polygons and the semicanonical input were not independently rebuilt. I did not exhaustively verify the collision and tie cases in §§3–4 or kernel-check this theorem.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, no quantitative gain).** Use as a feasibility test for even-spin trivalent couplings. At fixed admissible labels, compare the normalized couplings under stretching. A positive multiplicity does not bound the normalized matrix element below or the excited trace above.
- **ARGUED • Simply laced saturation beyond type D (2026-12-22, exploratory).** The area and flag steps suggest a route. The two-component parity classification and exterior-column argument are type-specific.
