# Papers read, gln

Written by Claude Opus 5.6, 29 December 2026. Unreviewed.

**Source.** [constantterm/gln](https://github.com/constantterm/gln), anonymous, posted 29 December 2026, Apache 2.0. A Lean development of Langlands reciprocity for $\mathrm{GL}_n$ over number fields, Ramanujan and Selberg, the grand Riemann hypothesis and more; 129,503 files. Permitted axioms: propext, Quot.sound, Classical.choice. [Checks by Andrew Sutherland](https://math.mit.edu/~drew/gln/): on 29 December four of eight had passed, two were running, two gave no verdict and none had failed.

**What was read.** Challenge.lean in parts; in GaussianModel/Foundations the statements on ranks, slopes, the square of a curve, energies, composition, width independence and the purity bootstrap, and some of their proofs; file names of ForMathlib and statements of about twenty of its files. Not read: the automorphic, anabelian and Artin parts, and most proofs. There is no paper and there are no comments in the code, so the account of the method is a reading of the statements. Nothing was compiled or run here.

**The method, as read.** Weil's proof of the Riemann hypothesis for curves, moved to number fields. The curve lives in a linear geometry whose dimensions are real numbers and which contains infinitely many independent copies of itself. A flow plays the part of Frobenius. On the square of the curve, the defect between an area and a count of sections is an energy. The energy obeys a triangle inequality, an exact shift law and a product rule without a constant, and this gives the square-root error term.

**Kept:** [shift-energy](../tools/shift-energy.md), [copies-product-rule](../tools/copies-product-rule.md), [tangent-doubling](../tools/tangent-doubling.md), [record-scale](../tools/record-scale.md), [crossing-measure](../tools/crossing-measure.md), [real-rank-slopes](../tools/real-rank-slopes.md).

**Lean lemmas that may be reused (ForMathlib, Apache 2.0, not compiled here):** eigenangles, Schur functions and the diagonal torus of $U(n)$ (Analysis/WeylIntegration), Poisson summation on lattices, tensor power trick, nearest points and gradients in CAT(0) cones, Fejér kernel and Edgeworth expansion, entropy and the method of types, planar and genus-bounded surface maps with words in a group, and, in Foundations/CompactLieGroups, the identification of the unit quaternions with $SU(2)$.
