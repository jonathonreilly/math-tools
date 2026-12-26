---
name: Total resolvent influence of a deletion by phase alignment
does: Bound the sum of absolute changes of all rooted transforms after one deletion independently of matrix size or maximal site weight.
use_when: A real stable determinant has many local log derivatives and summing individual absolute estimates loses the volume.
kind: bound
field: Stable polynomials and spectral geometry
status: proved
checked: Codex checked the phase choice and derived the sharper diagonal constant by a disk map. The infinite-volume extension was not fully audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §4.2 and §5, deletion estimates | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §4, far-deletion comparison
found: 2026-12-22
---

## Statement

**PROVED** in the mixed determinant setting with a universal constant. **CHECKED** here in the following general finite form. Let \(P\) be a nonzero multiaffine polynomial without zeros in the product upper half-plane. Assume the deletion \(Q=\partial_uP\) is nonzero there. At \(\mathbf z\) with \(y_v=\Im z_v>0\) put \(G_v(P)=\partial_v P/P\), and use zero for \(G_u(Q)\). Then
\[
 \sum_v y_v |G_v(P)-G_v(Q)|\le1.
\]
For \(P=\det(\operatorname{diag}\mathbf z-H)\) with \(H\) Hermitian, these are diagonal resolvents and their principal deletions. At common height \(y\) the unweighted bound is \(1/y\) per deletion, summed along a deletion order when each quotient satisfies the hypotheses.

## Why it works

**CHECKED — direct proof.** Since \(P\) is affine in \(z_u\), its unique root there lies in the closed lower half-plane. Thus \(F=P/Q\) maps the product into the upper half-plane. Use one complex parameter in all variables,
\[
 z_v(\zeta)=\Re z_v+i y_v\frac{1+\eta_v\zeta}{1-\eta_v\zeta},\qquad |\eta_v|=1.
\]
The derivative at zero is \(2iy_v\eta_v\). Choose phases aligning the differences of logarithmic derivatives. Schwarz's lemma applied after the half-plane automorphism sending \(F(0)\) to zero in the disk gives \(|F'(0)|\le2\Im F(0)\). Divide by \(2|F(0)|\) to finish. Equality holds for \(P=z_u\) at a purely imaginary point. A one-variable perturbation with all directions fixed equal would yield only a signed sum.

**PROVED** refinement in the quadratic paper. For the color-and-sign mixed determinant, one can also mark only off-diagonal edges of a particular color at unassigned sites in a weight band \(W\le b\) with neighboring weight ratios \(\le K\). Scale rows and columns there by \(1+\zeta\eta_v\) on both signs, leaving the shift fixed. For weighted zero-diagonal contractions \(W^{1/2}TW^{1/2}\), the perturbation norm is at most \(2|\zeta|\sqrt K b+|\zeta|^2b\). Keep it below \(y/2\). Nontrivial permutation cycles use each marked site twice. For \(r\) equally likely colors the log derivative becomes \(2/r\) times the phase-weighted sum of
\((F^0_{v,i}-z-a_v)G_v\), where \(F^0_{v,i}\) is the insertion quotient conditional on that color with original shift \(a_v\). A quotient remaining in the upper half-plane gives an absolute-sum deletion bound independent of weights outside the band. The paper proves that property for its perturbed determinants. It is an extra hypothesis for other perturbations.

## Limits

The estimate blows up near the real axis. It is for one deletion, not all missing sites free of charge. The paper passes from a deleted set of small invariant measure to integrated estimates via ordered changes and mass transport. I checked the finite derivative, not that passage in full.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), worth a finite test.** If a comparison after canceling the common bulk reduces to a bounded number of changed channels, use this to bound the sum of diagonal resolvent changes without a volume factor. First count the actual rank of a cut, even on a free box. A cut with order \(D^3\) independent channels loses the desired uniformity. An energy window shrinking in lattice units poses a second obstruction. Wilson partition functions are not supplied as stable determinants here.
- **ARGUED — localization and spectral shift (2026-12-22), untested.** Probe sparse impurities before averaging. A uniform real-axis bound fails already at a single pole.
