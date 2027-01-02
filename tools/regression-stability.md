---
name: Sharp stability of conditional second moments
does: Controls a regression Gram matrix under a change of law without dividing by a marginal density.
use_when: A changing measure acts both on the observations and on the conditional predictor.
kind: comparison
field: Probability and constructive field theory
status: proved
checked: CHECKED here by variational duality, sharp two-point limit and scalar Lean 4.37.1 checks
source: https://mathpreprints.org/LXLMB.XRCJJ/v1.pdf Lemma 3.3 step 5, pp. 14–15, bound 5 in the source, sharpening here
found: 2026-12-26
---

## Statement

PROVED in the source with constant 5 for the scalar absolutely continuous change. CHECKED sharper version here. Let \(P,Q\) be any two probabilities on one measurable space, \(\mathcal G\) a common sub-sigma-algebra, and \(Y\) a common real observable with \(|Y|\le M\) under both. Put \(X_R=\mathbf E_R[Y\mid\mathcal G]\) and \(d=\int |dP-dQ|\) using any common dominating measure. Then
\[
 |\mathbf E_P X_P^2-\mathbf E_Q X_Q^2|\le 2M^2d .
\]
The constant 2 is optimal. For real vector \(Y\) with Euclidean norm at most \(M\), the same bound holds in operator norm for the difference of the two matrices \(\mathbf E_R X_RX_R^*\).

## Why it works

The paper multiplies the difference of conditional means by the marginal likelihood before applying Jensen. CHECKED independent argument. For any law \(R\),
\[
 \mathbf E_R X_R^2=\sup_{g\ \mathcal G\text{-measurable},\ |g|\le M}\mathbf E_R(2gY-g^2).
\]
The difference from the optimum equals \(\mathbf E_R(g-X_R)^2\). The score ranges from \(-3M^2\) to \(M^2\). Centre at \(-M^2\) before comparing the two expectations. Take the supremum over the same bounded predictors, with clipped versions on null sets. Test scalar projections for the matrix assertion. For trivial \(\mathcal G\), move mass \(\epsilon\) from \(Y=M\) to \(-M\) starting at a point mass. The change is \(4\epsilon(1-\epsilon)M^2\) and \(d=2\epsilon\).

## Limits

This controls a squared conditional mean averaged under its own law. It gives no pointwise stability on rare conditions. With total variation defined as a supremum over events the coefficient is 4. Scalar score bounds and the example identity are kernel-checked in [TwoTime.lean](../work/2026-12-25/b18/TwoTime.lean). Conditional expectation and the supremum argument are hand checks.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Compare a Gram matrix of bounded, physically smeared loop predictors under local changes of measure, taking \(d\) only on the joint observable and conditioning data. Kill this approach if the restricted laws remain nearly singular or if normalization makes \(M\) diverge. Comparing two entire lattices at different cutoffs needs a common measurable observation first.
