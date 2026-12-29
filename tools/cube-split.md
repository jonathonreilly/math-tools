---
name: Minimum shared-table cost on a Boolean cube
does: Count compatible table assignments with a path budget of m(2^h−1)/h conditioned bits.
use_when: A constraint at each vertex reads one bit per row and each row ignores a prescribed set of axes.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex by independent partition and potential calculation
source: https://doi.org/10.5281/zenodo.25656699 main.pdf §§3–4, Lemmas 2–3, pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. On an h-dimensional binary cube (h ≥ 1), row i is an arbitrary Boolean table indexed by the axes outside a fixed set J_i of ignored axes. Each vertex x has its own allowed combinations of the row values there. Count all table assignments passing all tests. Let m count the rows with J_i nonempty. At a node with h free axes, split on an axis j minimizing
\[
q_j=\sum_{i:j\in J_i}2^{h-|J_i|}.
\]
Sum over settings of these q_j bits, remove those rows, and multiply the two child counts for each setting. At a point, count the allowed assignments of the remaining bits. Along any branch the sum of split costs is at most m(2^h−1)/h, with h and m measured at the root.

## Why it works

CHECKED. Each removed table is shared verbatim. Every remaining table has disjoint half-tables, so given the shared rows the two counts multiply. If d rows are removed, a=q_j/2^{h−1} satisfies a≤d and a≤m/h by averaging, since s·2^{1−s}≤1 for integer s≥1. The induction cost for h>1 is at most
\[
2^{h-1}a+(m-a)(2^{h-1}-1)/(h-1).
\]
It increases with a and substitution gives the bound. At h=1 the cost is m. The source uses a second inclusion–exclusion over forbidden output values to turn bijectivity into local tests.

## Limits

For h rows the path cost is at most 2^h−1 bits. This is a branching exponent, excluding work at the leaves and the outer inclusion–exclusion. A global constraint left across the cut invalidates the product. I did not check the bit-complexity proof or replay the Lean sources.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use seen. Even two-valued variables on a spatial separator would incur a growing enumeration cost without a separate compression bound.
