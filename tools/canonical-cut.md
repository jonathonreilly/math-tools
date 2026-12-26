---
name: Canonical sparse cut by additive bisection
does: Partition a weighted sum by a cheap separator without multiplying histories that admit several cuts.
use_when: Many shifts are cheap on average and the selector must be verifiable from disjoint pieces.
kind: counting
field: Counting complexity
status: proved
checked: Reader checked the selector and gluing accounting. Space bounds and number field reconstruction not audited.
source: https://arxiv.org/pdf/2612.40068v1 §§3–5, Lemmas 3.1 and 4.1, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. Suppose each history has nonnegative integer costs C_u on W≥1 ordered choices with \(\sum C_u\le H\) for fixed integer H. There is a unique deterministic assignment with \(C_u\le\lfloor H/W\rfloor\). For a proposed u, membership uses ≤⌈log₂ W⌉ tests of interval sums. If for fixed cut and boundary record histories correspond bijectively to tuples of pieces, weights multiply in a commutative ring and each tested sum adds, piece tables indexed by exact test totals suffice to sum the assigned weights.

## Why it works

CHECKED. Maintain \(W C(J)\le H|J|\), starting with all shifts. Take the first floor-half A if it passes this inequality, otherwise the remainder passes by subtraction. Equality always goes left. The path to a proposed leaf prescribes the tests. Convolve piece tables at fixed vector of totals, retaining only vectors taking that path. In a width-W grid shifted simultaneously in d axes, a move by at most one per coordinate charges the distinct residues of the lower moved coordinates. Thus H=d times the move budget suffices. Attribute the cost and weight to departure and force arrival. Preserve each ancestor's original test region even for moves leaving a child.

## Limits

Totals must survive exactly even if weights are reduced modulo an integer. The auxiliary table can cost (H+1) to the power ⌈log₂ W⌉. The cut controls event counts, with no gain for dense histories.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. In a positive defect expansion assign each winding configuration one cheap seam before summing. Kill if the expected event cost per seam grows with the lattice area or if the selection tests destroy cancellation between volumes. No dilute representation is supplied.
