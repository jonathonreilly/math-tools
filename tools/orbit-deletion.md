---
name: Orbit projections by ordered deletion
does: Bound the translation-invariant mass of sparse labeled configurations by deleting entries while retaining their relative positions.
use_when: A local update commutes with every deletion away from one site but a translation average is global.
kind: bound
field: Quantum probability and group actions
status: proved
checked: Codex verified the equal-label stabilizer count, the local norm estimate and the resulting constants.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000110-quantum-secure-luby-rackoff/quantum-secure-luby-rackoff.pdf §12.2, Definition 12.1 and Lemma 12.2, p. 26
found: 2026-12-22
---

## Statement

**PROVED** (Lemma 12.2, local-update formulation). Rows are indexed by a finite set, each with sites in $G=\mathbb F_2^n$ of size $N$. A basis configuration is a partial assignment of labels from a fixed finite alphabet to these sites. Start with every row empty. Interleave arbitrary workspace unitaries with $t$ steps controlled by an address register, each applying a unitary to the selected site and workspace while preserving the controlling address. Workspace operations alone do not touch the configuration. For row $v$, $Z_v$ is zero unless that row has one or two occupied sites, in which case it averages over translating that row, carrying labels with it. For the resulting unit vector $\psi$,
$$
 \sum_v\|Z_v\psi\|^2\le(4t^2+32t^3/9)/N .
$$

## Why it works

**CHECKED**. Define $B_1$ by summing over ways to delete one occupied site and record its row and label, with coefficient $N^{-1/2}$. Define $B_2$ similarly for ordered pairs in one row, recording the row, displacement and ordered labels. Keep the residual configuration in both maps. Projecting onto rows emptied by these deletions yields
$$
 \sum_v\|Z_v\psi\|^2\le\|B_1\psi\|^2+\tfrac12\|B_2\psi\|^2.
$$
For two distinct labels, the orbit occurs in both orders. For identical labels the orbit has size $N/2$ and each translate occurs twice in one amplitude. Both cases give a factor two in squared norm.

Terms avoiding the active address commute with the local step. Those touching it have norm at most $1/\sqrt N$ for one deletion and $2\sqrt{k/N}$ for two on configurations of size at most $k$. Indeed fixing the address in one ordered slot makes the other deleted site recoverable from the displacement, and there are at most $k$ choices for that partner. At step $j$ use size bounds $j-1,j$ on the two sides. Starting from zero, obtain $2t/\sqrt N$ and $8t^{3/2}/(3\sqrt N)$, using the trapezoid lower sum for the concave square root. Square and combine.

## Limits

The displacement is essential. Counting two equal labels as an orbit of size $N$ would miss a stabilizer. Initial occupied support, broad updates or changes of the address during a controlled update require additional terms.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct use for the full trace. A sparse marked expansion could use relative positions to project to zero spatial momentum. Reject it if the number of marks does not stay well below $N^{1/3}$, or if unmarked propagation changes the configuration. Continuous gauge averaging is a different projection.
