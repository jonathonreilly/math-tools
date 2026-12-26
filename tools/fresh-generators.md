---
name: Short binary lifts with disjoint labels
does: Realize every vector by at most one plus three times the kernel dimension in generators with fresh labels.
use_when: A projection has many redundant lifts and a small kernel while generator labels cannot repeat.
kind: construction
field: Additive combinatorics
status: proved
checked: Codex proved the dimension-dependent version and checked the label reserve.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-Hadwigers-conjecture-September-23-2026/paper.pdf §13, 12-status-span.tex, short generator lists
found: 2026-12-26
---

## Statement

PROVED for kernel dimension at most two. CHECKED generalization. Let $\pi:V\to B$ be onto between finite-dimensional binary vector spaces, $h=\dim\ker\pi$. Generators carry a left and a right label and repetitions of numerical values are allowed. After forbidding arbitrary sets of at most $3h+3$ labels on each side, suppose the remaining generators span $V$ and include a lift of **every** $b\in B$. Then each vector is a sum of between 1 and $1+3h$ generators with pairwise distinct left labels and pairwise distinct right labels.

## Why it works

CHECKED. At any stage with at most $3h+1$ labels reserved on each side let $H$ span zero-projection words of lengths one to three with disjoint labels avoiding the reserve. Two lifts of $b$ coincide modulo $H$ by comparison with a third avoiding both. Three fresh lifts of $b,c,b+c$ prove additivity. A lift of zero represents zero. Hence $B\to V/H$ is inverse to projection since the generators span, so $H=\ker\pi$.

Take one lift of the target projection. Reserve it. Greedily choose short words increasing the kernel span, reserving all their labels. Before the last choice at most $1+3(h-1)$ labels per side have been spent. Use the subset of this basis giving the discrepancy.

## Limits

Projection surjectivity of the span does not ensure singleton lifts. If the span changes under deletions, first delete bounded sets that decrease dimension until it stabilizes. Verify that the desired target still lies in the surviving span. In the paper solvability after such exclusions needs a separate argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Distinct labels do not imply spatial separation of the associated lattice supports or any decay of their amplitudes.
