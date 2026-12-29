---
name: Spectral disintegration of a holomorphic projective map
does: Project to central characters without point evaluation and force a drop of generic rank along moving orbits.
use_when: A unitary action on holomorphic coefficient lines has a connected central subgroup and the target is infinite dimensional.
kind: rigidity
field: Unitary representations and complex geometry
status: proved
checked: CHECKED by Codex for the countable series argument and the full-rank orbit contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/hilbert.tex#L353-L565 (§4, discrete monodromy and spectral projection)
found: 2026-12-26
---

## Statement

**PROVED (central-action step, with the Lie extension supplied).** Let a second-countable Lie group \(J\) with central identity component act holomorphically by biholomorphisms on a connected second-countable complex \(s\)-manifold \(Z\), and continuously by unitaries on a separable Hilbert space \(B\). Suppose a \(J\)-equivariant holomorphic immersion \(Z\to\mathbb P(B)\) has lines spanning \(B\) densely. Let \(\Gamma\) be a countable dense subgroup whose finite-dimensional complex representations have finite image. Decompose \(B\) over the characters of \(J^\circ\) using a finite scalar measure, with fibres \(B_\chi\).

Almost every nonzero fibre admits a projective holomorphic map from the complement of a proper analytic subset of \(Z\), given by the disintegrated local representatives, with dense spanning lines and \(\Gamma\)-equivariance. If \(J^\circ\) moves \(Z\), these maps have generic rank \(<s\). In particular if rank \(<s\) forces the corresponding coefficient space to be finite dimensional almost everywhere, then the connected action on \(Z\) is trivial.

## Why it works

**PROVED.** Decompose the Taylor coefficients of countably many local lifts, including overlap identities and scalar transition units. Centrality makes each group operator for \(\Gamma\) decomposable. Countability keeps the group law and the scalar action of \(\Gamma\cap J^\circ\) on one conull set.

**CHECKED.** On any strictly smaller polydisc, \(\sum_\alpha\|b_\alpha\|r^\alpha<\infty\) by Cauchy estimates. The integral of the fibrewise sum of norms is bounded by this times the square root of total measure. Use countably many smaller polydiscs and identify norm limits with fibre limits by subsequences. A measurable orthogonal complement of the coefficient spans would annihilate all coefficients upstairs and hence vanish. This avoids evaluating an arbitrary \(L^2\) class at a character.

**CHECKED.** The dense subgroup in the open identity component acts by scalars on each such fibre. Invariance of the common zero set and projective map extends by continuity. Full rank at a point isolates that point in its fibre by a finite-dimensional projection. Its connected orbit is then a singleton. Full rank is open, so holomorphic uniqueness forces a trivial action everywhere. If all fibres have finite dimension, each character has finite image on the dense subgroup and hence is trivial by connectedness. The initial immersion then also has discrete fibres and constant connected orbits.

## Limits

**CITED.** The spectral theorem and measurable decomposition are inputs. I did not check construction of the Lie extension or the minimal rank choice among tensors. One must justify that the projected objects are still in the comparison class. Fibre maps may have base loci.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A direct integral of transfer spectra alone provides no finite-dimensional holomorphic source or rank minimality.
- **ARGUED · Special quasi-projective fundamental groups (2026-12-26).** To attack an infinite quotient invisible to finite-dimensional images, check whether coefficient growth at the boundary survives disintegration. Open.
