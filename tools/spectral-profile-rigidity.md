---
name: Rigidity of proportional multiplicity profiles
does: For irreducible zero-sum Hermitian triples at the flag dimension threshold, proportional multiplicities force identical sizes and spectra.
use_when: A dimension count reduces strictness to the equality case of Cauchy–Schwarz for spectral multiplicities.
kind: rigidity
field: Moment geometry and quiver representations
status: proved
checked: Codex by hand, trace argument, fibre dimension, off-diagonal tangent count and summand comparison
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026/Tensor-Saturation-for-Even-Spin-Groups-September-24-2026.pdf §4.1, profile rigidity lemma and strict comparison count
found: 2026-12-22
---

## Statement

**PROVED.** Let \(X_1+X_2+X_3=0\) and \(X'_1+X'_2+X'_3=0\) be Hermitian triples on complex spaces of dimensions \(r,h>0\). Each triple is irreducible, meaning there is no common nonzero proper invariant subspace. Record \(m_i(a)=\dim\ker(X_i-aI)\) and \(m'_i(a)\) at all numerical levels in either triple, including zeros for absent levels. If \(m,m'\) are proportional and
\[
 \sum_{i,a}m_i(a)^2=r^2,\qquad \sum_{i,a}m'_i(a)^2=h^2 ,
\]
then \(r=h\) and \(m=m'\).

## Why it works

**CHECKED.** A map \(L\) preserving all three upper spectral filtrations sends level \(a\) only to \(a'\ge a\). Each trace
\(\operatorname{tr}(L^*X'_iL-L^*L X_i)=\sum_{a,a'}(a'-a)\|L_{a',a}\|_{\rm HS}^2\)
is nonnegative. Their sum is zero, forcing actual intertwining. Thus endomorphisms are scalar and inequivalent irreducible triples have no nonzero flag maps.

The product of three flag varieties for \(m\) has complex dimension \((3r^2-\|m\|^2)/2=r^2\). The corresponding Hermitian orbits together have real dimension \(2r^2\). The derivative of addition has orthogonal cokernel given by common commuting Hermitians, hence is onto traceless Hermitians. The local zero fibre has dimension \(r^2+1\), two above the unitary orbit. Irreducibility is open, so choose any finite number of pairwise inequivalent triples.

**PROVED.** Form direct sums of \(b\) such flags, varying summands and the frame. Each ordered off-diagonal tangent block has dimension \(r^2\), and frame variations into it have zero kernel by the flag-map calculation. The diagonal blocks vary freely. The differential is onto, so the image with scalar-endomorphism summands contains a nonempty Zariski open subset of the flag variety of profile \(bm\) by constructibility. **CITED.** This step uses Chevalley's theorem.

**CHECKED.** Choose \(bm=b'm'\) and intersect the two open subsets in that irreducible variety. Projecting one summand through the other decomposition and back gives endomorphisms summing to the identity. Some composite \(gf=cI\) has \(c\ne0\). Since \(fg\) too is scalar and \(fgf=cf\), it equals \(cI\). This identifies summands and proves size equality.

## Limits

**CHECKED.** Common numerical levels are necessary for the trace proof. Repeating a triple by direct sum preserves the normalized squared profile and gives proportional profiles at different ranks, showing why irreducibility matters. The conclusion does not assert unitary equivalence. I did not independently reconstruct all the orthogonal stabilizer reductions in the application.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, exploratory).** A finite-dimensional equality case for three flux generators with zero sum might force matching blocks. Check irreducibility and the exact multiplicity identity first. This yields no lower bound for almost equality as representations grow.
- **ARGUED • Additive Deligne–Simpson problem (2026-12-22, structural use).** Compare candidate irreducible Hermitian spectral data on a common ray at the dimension threshold. General nonnormal matrices lose the positive trace argument.
