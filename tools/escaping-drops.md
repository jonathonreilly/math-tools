---
name: Delete escaping drops to attain a limiting rate
does: Show that a decreasing sequence of worst-case rates on growing packing polytopes eventually attains its infimum.
use_when: Each vertex has boundedly many jumps and the coefficient of a distant jump becomes negative just above the limiting rate.
kind: local-to-global
field: Fair division and linear optimization
status: proved
checked: Codex checked the floor slack, vertex support bound and finite-attainment contradiction.
source: https://arxiv.org/pdf/2612.41215v1, pp. 7–8 and 12–14, Lemmas 2.4, 3.5–3.6
found: 2026-12-26
---

## Statement

PROVED. Fix an infinite word on \(n\ge1\) recipients and a recipient \(i\). For every finite prefix assume its \(i\)-load is at most \(R<\infty\) under all descending nonnegative costs packable in \(n\) unit bins. Let \(t(k)\) count occurrences up to \(k\), \(t(0)=0\). For each such cost vector put \(T=n-\sum c_j,\ L=\sum_{j:a_j=i}c_j\). The infimum \(x\) of \((R-L)/T\) over all prefixes and \(T>0\) is attained by a finite packing vertex with at most \(n\) positive drops \(c_j-c_{j+1}\), taking a trailing zero. For every attaining vector its last positive rank \(h\) (zero if empty) maximizes \(t(k)-kx\) over all \(k\ge0\).

## Why it works

Fix a packing. In drop coordinates each bin gives one linear inequality, besides nonnegativity. More than \(n\) positive drops allow a nonzero two-sided perturbation fixing all bin loads. The ratio minimum on a prefix can be taken at a vertex since zero-slack vertices have nonnegative numerator. CHECKED appending \(k-h\) chores of size \(T/(k-h+n)\) works for large \(k\) by summing residual capacities rounded down, losing at most \(n\) slots. This forces \(\limsup t(k)/k\le x\).

From minimizing prefix vertices pass to a subsequence with each drop position constant or escaping. If the best rate on the fixed positions' prefix strictly exceeds \(x\), choose \(v\) between. Late witnesses violate \(L+vT\le R\), but each escaping drop has negative coefficient \(t(k)-kv\). Deleting those drops preserves packing and the violation, impossible. Finally move a little of the last drop earlier, or extend a tiny equal-cost tail using positive slack. Any greater discrepancy would violate \(L+xT\le R\).

## Limits

Fixed bin count and downward closure are essential. The proof gives neither a short prefix bound nor an efficient search. It establishes attainment for the rate, not by itself for the unpriced load.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, untested as a compactness diagnostic. Test whether a scale optimization has uniformly bounded active constraints and whether deleting remote scales preserves feasibility. No such property is known here.
