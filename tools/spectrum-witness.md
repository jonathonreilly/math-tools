---
name: Cycle spectrum search by exact witness coverage
does: Replace a graph realization problem by selected cycles and lazy forbidden-edge clauses.
use_when: Positive demands have short edge witnesses and deletion cannot generate forbidden occurrences.
kind: computation-to-proof
field: Extremal graph theory
status: proved
checked: Codex checked completeness, symmetry and termination by hand, no SAT or count replay
source: https://github.com/jrusakie/erdos84-cycle-sets/blob/89c56565b718caa00890b8b071676b1b73431200/proof.md §§1–2, Lemmas 2–3, Corollary 4, Theorem 5. https://github.com/jrusakie/erdos84-cycle-sets/blob/89c56565b718caa00890b8b071676b1b73431200/README.md for computational scope
found: 2026-12-26
---

## Statement

PROVED. For a simple undirected graph on $n$ labelled vertices with desired set of simple cycle lengths $T\subseteq\{3,\ldots,n\}$, the empty case uses no edges. Otherwise put $m=\max T$. It suffices and is necessary to find one simple cycle per desired length, the longest fixed in order on $0,\ldots,m-1$, such that **their union** contains no cycle of length outside $T$. Require lexicographically maximal row-major upper triangle under dihedral symmetries of the base and permutations of the other vertices. It suffices for search to impose any subset of these comparisons.

## Why it works

CITED and PROVED. In a minimal witness each edge is compulsory for some length (Manyama). CHECKED. More directly, choose any representatives and discard all other edges. Each required cycle survives and no new one appears. Relabel the base, maximize over its stabilizer, then choose each shorter cycle's least vertex first and the smaller of its neighbours second. Adjacent transpositions of unused labels outside the base force decreasing binary columns on the base and nonisolates before isolates.

PROVED. Encode distinct positions and consecutive pairs on each cycle. Make an edge true iff selected in either orientation, including the base. On each feasible model find a forbidden simple cycle $C$ and add $\bigvee_{e\in C}\neg x_e$. This eliminates at least one edge set without removing a valid one. An exhaustive separation pass is required before accepting.

## Limits

Induced cycles would break deletion monotonicity (delete a diagonal of a square). Worst case exponential. The final counts require independently verified witnesses and exclusion certificates. The reported Lean scope does not include those counts.

## Tried on

- Erdős 84 (2026-12-26) · ARGUED. Worked in the authors' finite computations through order 18. No asymptotic count follows.
- Yang–Mills (2026-12-26) · ARGUED. No direct use. Dropping plaquettes changes signed amplitudes and can expose an open boundary.
- Caccetta–Häggkvist conjecture (2026-12-26) · ARGUED, finite cases only. For $n$ vertices and minimum outdegree $d>0$, choose exactly $d$ outgoing arcs per vertex as the witnesses and lazily forbid directed cycles of length at most $\lceil n/d\rceil$. Any counterexample survives this trimming. The undirected base-cycle symmetry is unavailable, and an exclusion proof needs certificates for every solver call on which it relies.
