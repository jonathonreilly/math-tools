---
name: Destroying large intersections by coordinate spread
does: Build one family defeating every normal fine filter from eventual growth at good points.
use_when: Large selections contain many distinct coordinate values even after thinning.
kind: logic
field: Set theory
status: proved
checked: CHECKED by Codex on thinning triples and repeated sets. Construction of the good sequence by forcing not checked.
source: https://hexagonmath.org/2612.07517v1 — Section on a family defeating every measure, good-point lemma · [TeX 23](../work/23.txt) lines 685, 702
found: 2026-12-27
---

## Statement

PROVED. Suppose \(\kappa\) regular uncountable, \(\mathrm{cf}(\lambda)=\kappa<\lambda\). Let \(f_\alpha:\kappa\to\lambda\) for \(\alpha<\lambda^+\) be eventually strictly increasing in \(\alpha\) for each pair. Assume a club \(E\subseteq\lambda^+\) such that for each \(\delta\in E\) of cofinality \(\kappa^+\), an unbounded \(A\subset\delta\) and \(j<\kappa\) give simultaneous strict increase on \(A\) at every \(i\ge j\). There are \(\lambda^+\) distinct subsets of \([\lambda]^{<\kappa}\) belonging to every normal fine filter whose every \(\kappa^+\)-fold intersection misses a singleton cone.

## Why it works

Use \(B_\alpha=\{x:f_\alpha[x\cap\kappa]\subseteq x\}\) for \(\alpha\in E\). Normality diagonally intersects the fine requirements \(f_\alpha(i)\in x\) for \(i\in x\cap\kappa\). Take the first \(\kappa^+\) selected indices. Their supremum is in \(E\) and has cofinality \(\kappa^+\). Interleave successive disjoint triples with endpoints in \(A\) and middle in the selection. CHECKED. Each triple has a tail where comparisons hold, and some common starting point \(i\ge j\) works on \(\kappa^+\) triples by regularity. Middle values there are all distinct. No \(x\) in the intersection can contain \(i\). A single \(B_\alpha\) meets every cone by countable closure, so repeats have multiplicity at most \(\kappa\).

## Limits

Eventual pairwise comparison alone gives no common cutoff on the endpoints. Filter fineness means every singleton cone is large. Normality means closure under the diagonal intersection used above.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No use seen.
- Benhamou–Weltsch selection question (2026-12-27) · PROVED as the obstruction step in the source. A new long family can change selection even if its individual sets and the original measure are old.
