---
name: Scalar sharpness test for a squared slab recursion
does: Recover the exact exponent of a squared-norm propagation inequality.
use_when: A rate is inferred from a folding recursion with two time lengths.
kind: counterexample
field: Spectral theory
status: proved
checked: Scan author checked the scalar counterexample and inspected assumptions in the Lean declarations
source: [slab theorem and proof](https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/paper/Wirkung_4D_Yang_Mills_Existence_And_Mass_Gap_All13_2026.tex#L673-L701) [Lean declarations](https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/proofs/Ym4dTrue4dWilsonCore.lean#L1136-L1191) [integer lemma, L1139–1142](https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/proofs/Ym4dTrue4dWilsonCore.lean#L1139-L1142) [2026-12-22 L131–144](../reports/arxiv-scan-2026-12-22-astra63.md#L131-L144)
found: 2026-12-22
---

## Statement

For a positive self-adjoint contraction $T$ on a reducing subspace, $d\ge1$ integer, $0<q<1/2$, $\|T^df\|^2\le q(\|f\|^2+\|T^{2d}f\|^2)$ for all vectors there iff $\|T\|\le\exp[-\operatorname{arcosh}(1/(2q))/(2d)]$.

## Why it works

Spectral calculus gives $x^{2d}\le q(1+x^{4d})$ and $x=e^{-m}$ yields the factor $2d$. The fair-sign kernel $(1+xst)/2$, $0<x<1/2$, saturates this at $q=x^{2d}/(1+x^{4d})$ on centered signs, yet $2q<x$.

## Limits

A pairing with $T^d$ on the left and $\|T^df\|^2$ on the right would instead bound $x^d$. Neither version justifies silently removing the power.

## Tried on

- Yang–Mills mass gap (2026-12-22): Failed for the displayed Foss implication. The cited integer declaration assumes the eigenvalue bound. Exact local integrations do not bound all surviving channels. This identifies a specific defect in the claim.
