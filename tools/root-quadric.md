---
name: Removing root stabilizers by independent pairs of quadrics
does: Present the group of an order-two root fourfold as a quotient of the group of a smooth projective eightfold while preserving specialness.
use_when: A divisor need not have a global square root and one needs a manifold mapping to the orbifold with connected general fibre.
kind: construction
field: Complex orbifolds
status: proved
checked: CHECKED by Codex for fixed-locus incidence, the rank test on divisors and meridian descent.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-conditional-abelianity-theorem-for-special-fourfold-pairs-with-a-half-weight-divisor-October-5-2026/build/source/sections/introduction.tex#L15-L50 (§1, conventions and conditional application) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-conditional-abelianity-theorem-for-special-fourfold-pairs-with-a-half-weight-divisor-October-5-2026/build/source/sections/transfer.tex#L1-L79 (§3, transfer) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-conditional-abelianity-theorem-for-special-fourfold-pairs-with-a-half-weight-divisor-October-5-2026/build/source/sections/quadrics.tex#L1-L121 (§4, two diagonal quadrics per factor)
found: 2026-12-26
---

## Statement

**PROVED.** For a connected smooth complex projective fourfold \(X\) and nonempty smooth connected reduced divisor \(D\), let \(\mathcal X\) have charts \(w^2=t_D\) modulo sign. There is a connected smooth projective eightfold \(Y\to\mathcal X\) with coarse map \(g:Y\to X\) surjective and \(g^*D\) even. Its smooth general fibre is a product of four genus-one curves. There is a submersive lift at some point over the general point of every base prime, using the root chart over \(D\). Then
\[
 \pi_1(Y)\twoheadrightarrow\pi_1(X\setminus D)/\langle\!\langle\gamma^2\rangle\!\rangle
\]
for a meridian \(\gamma\), and specialness of \(\mathcal X\) implies specialness of \(Y\). Here special excludes nonzero line maps \(L\to\Omega^p,\ \kappa(L)=p>0\), in equivariant charts as needed. These last two implications work in any base dimension with the same divisor hypotheses, even pullback, submersion tests and smooth connected general fibre with trivial cotangent on a connected smooth projective source.

## Why it works

**PROVED.** Write \(T^2=\mathcal O(D)\) upstairs for the root line. In four copies of \(\mathbb P(\mathcal O^2\oplus T\oplus T)\) over that same root, impose two equations per factor \(C_j(z_i^2)_i=0\). Use independent sections of \(M,M,M(-D),M(-D)\) per row for globally generated \(M,M(-D)\). Evaluation is onto even on \(D\). Universal incidence is smooth. **CITED.** Generic smoothness gives smooth total space for general parameters. Squaring coordinates gives a finite map to an ordinary projective bundle product, hence projectivity. Take the unique dominating component.

**CHECKED.** A fixed point lies on one of two eigenspace lines per factor, forcing one pair determinant to vanish in each independent matrix. Four conditions exceed \(\dim D=3\). Rank failure for any three columns has codimension two, so at the generic point of every prime the kernel contains a vector with all entries nonzero. Its square roots make \(2C_j\operatorname{diag}(z)\) surjective. Generically all pairs are independent, giving smooth connected intersections of two quadrics of genus one.

**PROVED.** On a smooth general fibre the cotangent filtration has trivial graded pieces. A putative line of maximal section growth has a nonzero dual section there and is trivialized by any nonzero plurisection after taking powers. Ratios descend. Taking roots of sections on a resolution and using closedness identifies the line with the wedge of their ratio differentials. Coefficients also descend by compact connected fibres. The divisorial submersions detect all poles of those tensors by local sections. Finally loops lift over the smooth locus and meridians killed on filling map to even powers.

## Limits

**CITED.** Virtual abelianity additionally assumes the manifold theorem in dimension eight. The construction itself does not use that assumption. I did not audit the companion theorem or the saturation and algebraization inputs. Generic smoothness alone leaves possible poles over a divisor.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Free diagonal sign actions do not estimate the probabilities of electric sectors.
- **ARGUED · Orbifold abelianity conjecture (2026-12-26).** For other orders first check the fixed eigenspaces and the cotangent of the replacement complete intersection. Either test can fail. Open as a transfer.
