---
name: Deterministic projection partitions after forgetting labels
does: Use weak mixing to remove randomness in a partition with finitely many translation orbits.
use_when: Labels vary under disintegration but their finite-rank projection weights move isometrically.
kind: rigidity
field: Ergodic theory and operator algebras
status: proved
checked: CHECKED here by orbit separation and the two-copy distance test
source: [Family 286, §13, deterministic atom partition and arithmetic recovery](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmeticity-of-twisted-finite-correspondences-for-lattices-over-local-fields-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED step after disintegration. Let a countable group $\Gamma$ act projectively by unitaries $\pi$ on a separable Hilbert space, with every matrix coefficient tending to zero off finite sets. Let a countable group $\Lambda$ act by commuting projective unitaries $\rho$ (commuting conjugations suffice). On a probability space with a measure-preserving $\Lambda$ action ergodic on its diagonal square, suppose a measurable random orthogonal partition of the identity by nonzero finite-rank projections consists of finitely many full $\operatorname{Ad}\pi$ orbits, with measurably enumerable representatives. Suppose $\Lambda$ carries the partition equivariantly by $\operatorname{Ad}\rho$. Then the unlabelled partition is almost surely fixed.

## Why it works

CHECKED. On projection orbits take the infimum of Hilbert–Schmidt distances over translates. Its square before minimizing is
$\operatorname{rank}p+\operatorname{rank}q-2\operatorname{Tr}(p\pi(g)q\pi(g)^*)$.
At infinity the cross term vanishes. Distance zero thus implies equality after a single translate. The orbit metric is separable, as is the Hausdorff metric on its nonempty finite subsets. Encode just the finite set of orbits. Its distance on two independent draws is invariant, hence constant. For any radius a ball of that radius has positive probability by separability. Drawing both in it forces the constant to be zero. Taking the union of full orbits recovers the partition.

## Limits

The labels need not be fixed. Mere ergodicity fails for a nontrivial transitive finite isometric action. Without coefficient decay distinct orbits may have distance zero. I did not verify the manufacture of commuting boundary measurements in the manuscript.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. For candidate superselection labels, first check finite rank, finitely many orbits and weak mixing of the acting symmetry. An invariant nonconstant pair distance kills the last premise. Using a mixing conclusion as an input to prove the gap risks circularity.
