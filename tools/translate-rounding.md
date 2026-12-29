---
name: Triangular rounding from overlap of translates
does: Choose a point of a convex body in successive prescribed residue classes with bounded displacement.
use_when: Each new congruence depends arbitrarily on the preceding coordinates.
kind: construction
field: Discrepancy theory
status: proved
checked: CHECKED by Codex by integrating the smaller translate and tracking the future bits
source: https://hexagonmath.org/2612.09576v1 pp. 6 and 22–24, Theorem 23 and Lemma 7
found: 2026-12-28
---

## Statement

**PROVED.** Let a compactly supported probability density on \(\mathbb R^n\) of mean \(\mu\) vanish outside a closed convex \(D\). If translation by \(5e_j\) changes it by total variation at most \(1/5\) for every coordinate, arbitrary functions \(\xi_j:\mathbb R^{j-1}\to\mathbb R\) admit \(f\in D\) with \(|f_j-\mu_j|\le5/2\) and \(f_j\in\xi_j(f_{<j})+2\mathbb Z\).

In particular for finitely many real test matrices \(T_s\) on \(n\) columns indexed by integers \(s\ge2\), row Euclidean norms at most one and column norms at most \(s\) in each matrix, one can achieve those congruences, \(\|f\|_\infty\le5/2\) and \(\|T_sf\|_\infty\le A\sqrt{\log s}\) for an absolute \(A\).

## Why it works

**CHECKED.** In reverse order replace each current joint density \(q\) by the two half-weighted sorted values of \(q(t\pm(5/2)e_j)\), recording a bit for the smaller. Sorting contracts paired \(\ell^1\) differences, preserving the unused variation bounds. The bit has probability at least \((1-1/5)/2=2/5\). Undo forward. Either sign is possible on the smaller branch, at least one elsewhere. Earlier decisions move neither this coordinate nor its bit. Varying the mixing probability therefore sweeps a mean interval of length at least two. Later decisions leave it fixed. Convexity puts the final mean in \(D\).

**PROVED.** For strips use a broad Gaussian times squared even log-concave cutoffs. Remove one cutoff for a subgaussian tail estimate. In the overlap of square roots the loss per strip is quadratic in the coordinate shift times that tail, summable by the column bounds.

## Limits

Existential. With \(\xi_i=1-b_i\) and predictable \(|b_i|<1/2\) on all feasible inputs, \(f_i+b_i\) is odd of magnitude below three. Equality in the correction bound can let three through. I did not check all forest estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct pressure bound. Selecting a rounded action by feasibility says nothing about the volume of its good configurations.
- **ARGUED** Komlós conjecture (2026-12-28) — partial. Take \(s=2\) and all \(\xi_i=1\). Odd integers of magnitude at most \(5/2\) are signs. The row norm hypothesis remains a barrier since one row can have norm \(\sqrt n\) under the conjecture's unit column bound.
