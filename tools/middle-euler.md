---
name: One-sided Euler correction for convolution
does: Convert fixed-point restriction into a homomorphism by dividing at just the outgoing end.
use_when: Two correspondences compose along a common smooth factor with a moving normal bundle.
kind: algebraic
field: Equivariant intersection theory
status: proved
checked: CHECKED by hand here, the two products agree on pushed classes and the diagonal maps to the unit.
source: https://arxiv.org/pdf/2612.39878 §4, Lemma 4.1 and Proposition 4.2, pp. 20–23
found: 2026-12-26
---

## Statement

**PROVED.** Take smooth complex quasi-projective \(G\)-varieties \(X_i\) for reductive \(G\), normal \(H\), smooth \(F_i=X_i^H\). Use equivariant oriented cohomology with supports, refined pullback, proper pushforward, projection, self-intersection and excess formulas. Take invariant closed \(Z_{ij}\subset X_i\times X_j\) with \(Z_{12}\times_{X_2}Z_{23}\to Z_{13}\) proper via projection, and restrict supports to \(F_i\times F_j\). Extend coefficients so \(e_i=e_G(N_{F_i/X_i})\) are units. Write \(i_{ij}\) for the product inclusion.

For \(a_{ij}\) in the image of \(i_{ij*}\) on these supports, the map
\[
 B_{ij}a=(1\boxtimes e_j^{-1})i_{ij}^*a
\]
satisfies \(B_{13}(a_{12}*a_{23})=B_{12}a_{12}*B_{23}a_{23}\), where \(a*b=p_{13*}(p_{12}^*a\,p_{23}^*b)\). Surjectivity of the two input pushforwards suffices for all inputs.

## Why it works

**PROVED.** Intersecting the fixed middle factor twice leaves one excess normal bundle. Hence \((i_*g)*(i_*h)=i_*p_{13*}(g_{12}e_2h_{23})\), with the inner projection on fixed loci.

**CHECKED.** Self-intersection gives \(B_{ij}i_*g=e_i g\). Each route therefore gives \(e_1p_{13*}(g_{12}e_2h_{23})\). Pulling back a diagonal yields the fixed diagonal times its excess \(e_i\), so division preserves the identity. I did not check the construction of the Morava coefficient extension in §8.

## Limits

**ARGUED.** Dividing at both ends drops the internal weight. Euler invertibility alone does not supply the image hypothesis.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, failed for a literal restriction.** Two kernels supported through an intermediate point outside the fixed locus can compose to a nonzero kernel between fixed endpoints. Test this on a two-point intermediate space before seeking any determinant correction.
