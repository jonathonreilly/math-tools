---
name: Signed counts for equality under all public updates
does: Decide when two normalized likelihood products are identical for every common signal.
use_when: Different histories reuse the same predictive measures in numerators and normalizers.
kind: rigidity
field: Bayesian updating
status: proved
checked: CHECKED by Codex by separating the finite list with one continuous test and factoring univariate polynomials
source: https://hexagonmath.org/2612.09493v1 §7.4 p. 31, Proposition 7.4
found: 2026-12-29
---

## Statement

PROVED. Let \(\Theta\) be compact Hausdorff with regular Borel probability measures. A finite word lists pairs \((\theta_k,\alpha_k)\) of points and probabilities on it. Its weight for continuous \(0\le l\le1\) is \(\prod_k l(\theta_k)/\alpha_k(l)\), when all denominators are positive. Two words agree for every strictly positive continuous likelihood below 1 iff their signed multiplicities
\[
 c(\nu)=\#\{k:\delta_{\theta_k}=\nu\}-\#\{k:\alpha_k=\nu\}
\]
agree for every probability \(\nu\). Agreement extends to all jointly defined weights. Empty products are allowed.

## Why it works

Continuous functions separate distinct regular probabilities. Avoid finitely many hyperplanes to pick g whose expectations on the support of the count difference are nonzero and distinct. Use \(l=(1+sg)/2\) near zero. Total signed count vanishes so constants cancel. After clearing denominators the multiplicities of roots \(-1/\nu(g)\) recover all counts. Approach boundary likelihoods by \((l+\epsilon)/(1+2\epsilon)\).

## Limits

This is pointwise and requires a common free test family. It gives no stability under near agreement. The categorical correspondence and quotient adjunctions were not checked.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. A diagnostic for exact cancellation in products of reweighted partition functions. If the comparison is claimed for every continuous common source, list the normalized pushforward laws and cancel literal duplicates. A surviving signed term disproves the identity. The Wilson one-parameter family alone does not supply those tests. Untested.
