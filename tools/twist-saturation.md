---
name: Enlarging one spectral fiber by discrete twists
does: Show a twist-invariant closed set is the entire variety from a single transverse point on one fiber.
use_when: An arithmetic construction fixes the wrong number of eigenvalues but preserves an integral matrix shear.
kind: rigidity
field: Character varieties
status: proved
checked: CHECKED by reader for the twist identity, the test-point derivative and the torus density argument. Irreducibility and arithmetic gluing were not independently checked.
source: §7 closed surfaces https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-points-on-character-varieties-of-curves-September-25-2026/build/sections/dynamics.tex#L16-L157
found: 2026-12-26
---

## Statement

PROVED · Let \(g,n\ge2,\ c^n=1\) over \(\mathbb C\). In the irreducible variety \(V\) of invertible matrix pairs satisfying \(\prod_{j=1}^g[A_j,B_j]=cI\), with \([A,B]=ABA^{-1}B^{-1}\), let \(D\) be Zariski closed and stable under \(A_1\mapsto A_1 B_1^{\pm1}\). If it contains the whole fiber of the characteristic polynomial of \(A_1\) for one choice of distinct nonzero roots \(\alpha_i\), then \(D=V\). This is the geometric part of the paper's argument. Its special choice of roots is needed to put the fiber inside the integral closure.

## Why it works

CHECKED · The shear preserves the commutator. Test at \(A_1=\operatorname{diag}\alpha_i,\ B_1=\operatorname{diag}p_i\) for distinct rational primes. Use the cyclic shift \(P\) and \(\operatorname{diag}(1,c^{-1},\ldots,c^{1-n})\) on handle two and identities elsewhere. Conjugation by \(P\) multiplies this diagonal by \(c\), including the last-to-first crossing. Varying \(B_1,B_2\) gives off-diagonal and traceless diagonal directions by \(\operatorname{Ad}_{A_1}-1,\operatorname{Ad}_P-1\). Diagonal changes of \(A_1\) are free and have invertible spectral derivative by the Vandermonde determinant.

PROVED · On a small analytic fiber patch label the eigenvalues and projectors of \(B_1\) holomorphically. Each nonzero integral multiplicative relation fails at the test point. Baire leaves a dense subset with no relations. Powers are then Zariski dense in the diagonal torus in that eigenbasis. CHECKED · Evaluating a Laurent polynomial on powers gives a sum of distinct exponentials, forced zero coefficientwise by a Vandermonde matrix. Closedness extends all these twists to the patch. At the test point they supply every missing spectral direction. The image contains an analytic open set and hence is Zariski dense.

## Limits

ARGUED · Need only a smooth patch in the closed set and transversality there. Irreducibility is essential to reach all components. A fixed determinant forces a relation and changes the torus. Zariski density gives no lower bound on the frequency of a visit.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a mixing criterion. On SU(2) the eigenvalues are reciprocal, and a single plaquette-preserving shear need not preserve neighboring plaquettes. Even irrational rotations of a circle can have eigenvalues arbitrarily close to one.
- Mapping class group orbit closures (2026-12-26) · ARGUED, untested. Test the rank of the centralizer motions on a fixed-spectrum patch before seeking arithmetic density.
