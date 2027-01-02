---
name: Transferring partial inverse hardness through an optimal face
does: Encode an existential-universal choice by requiring one costly literal in some minimizer and preserve it under solution embeddings.
use_when: An inverse problem allows bounded weight perturbations and ties among optima.
kind: logic
field: Optimization complexity
status: proved
checked: CHECKED by hand, strict separation across faces and ties within the face
source: https://arxiv.org/pdf/2612.35701v1 Theorems 26 and 30, pp. 18–21
found: 2026-12-26
---

## Statement

PROVED ([Theorems 26, 30](https://arxiv.org/pdf/2612.35701v1#page=18)). Minimize additive literal costs over satisfying truth assignments, selecting exactly the true literal per variable. Deciding whether some costs in the prescribed closed intervals admit **some** optimum containing a designated literal is \(\Sigma_2^P\)-complete, even for CNF with that positive literal in every clause and endpoints in \(\{0,1\}\).

Hardness transfers to minimization over finite subsets of a universe of size \(n\) if a polynomial-time map on these padded formulas gives integral base costs \(d\) and an injection of literals such that projections of all base optima are exactly the satisfying literal sets. The target must allow the intervals below. Membership holds with polynomial instance and certificate lengths and polynomial-time feasible-set verification.

## Why it works

For \(\exists X\forall Y\,\psi\) with DNF matrix, pad each clause of \(\neg\psi\) with \(z\). Give \(z,\neg z\) costs \(1,0\), both signs of \(Y\) zero, and each sign of \(X\) an independent interval \([0,1]\). CHECKED a witnessing assignment makes its literals free and their opposites cost one. Any feasible solution omitting \(z\) then costs at least one. Conversely, a falsifying \(Y\) at an optimum's \(X\) would save exactly one by dropping \(z\).

Translate each embedded interval by \((2n+1)d_e\) and freeze other coordinates at this base multiple. A unit base gap beats the entire perturbation in \([0,n]\). Within the face only projected costs matter. For membership, given a proposed feasible winner, minimize its costs and maximize all others coordinatewise within the box. This preserves every weak comparison. Universally check competitors.

## Limits

Changing “some” to “every” breaks the tie argument. Ordinary yes/no reductions do not ensure exact projection. I did not check the general norm-encoding theorems.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use seen. The finite-temperature trace includes the entire excited spectrum, and no integral base gap is available.
