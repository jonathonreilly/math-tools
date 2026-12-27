---
name: Selection rule for disjoint order parameters
does: Converts the number of touched blocks into an exact limit on the change of a measured average.
use_when: Two phases are separated in an order parameter and updates touch few of its constituent observables.
kind: bound
field: Quantum statistical mechanics
status: proved
checked: CHECKED the support argument by joint spectral decomposition.
source: https://arxiv.org/pdf/2612.39095 Artymowicz, Ragone and Scalet, proof of Lemma 4.1, equations (4.4)–(4.5).
found: 2026-12-24
---

## Statement

**PROVED.** On a finite tensor product let $`O_i`$ be self-adjoint, mutually disjoint in support with $`\|O_i\|\le M`$. For $`A=n^{-1}\sum_{i=1}^n O_i`$ and an operator $`X`$ touching at most $`k`$ of their supports, $`\mathbf1_I(A) X\mathbf1_J(A)=0`$ if $`\mathrm{dist}(I,J)>2kM/n`$.

## Why it works

**CHECKED.** Expand both projections into products of the individual spectral projections. Untouched labels must agree for a matrix element to survive. The total change of the remaining labels is at most $`2kM`$. If the operator has a norm-small remainder the same block has norm at most the remainder norm.

## Limits

**ARGUED.** A dynamical bottleneck also needs appreciable mass on both sides and very little in between. The conclusion concerns matrix elements of a specified local operation. It alone gives no physical gap bound.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Test a proposed block sampler with an average of disjoint bounded Wilson loops. If typical redraws touch a positive fraction of the loops, the selection interval can span both modes. Open as a diagnostic.
