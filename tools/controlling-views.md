---
name: Controlling pair of views
does: Five forbidden submatrices force a small residual view or a pair whose union all other rows see.
use_when: Responses depend on overlapping coordinate sets and local choices must glue.
kind: local-to-global
field: Combinatorics and logic
status: proved
checked: Private-column extraction and all third-row cases by Codex (hand check)
source: https://hexagonmath.org/2612.05807v1 §§2–3, Definition 2.1 and Lemma 3.1, pp. 6 and 10
found: 2026-12-22
---

## Statement

PROVED. Let a nonempty list of sets be rows of a membership matrix. For fixed $q\ge2$ exclude, up to row and column deletion and permutation, the patterns
$$(X,Y,Z),\quad(X,X,Y),\quad(Xk,Y,XY),\quad(Xk,Yk,XY),\quad({\bf1}_{i\ne j})_{i,j=1}^q,$$
where $X,Y,Z$ are disjoint blocks of $q$ columns, $k$ one extra column and concatenation denotes union. Let $A$ be a smallest row and $J$ the intersection. Either $|A\setminus J|\le4q^2$, or some row $B$ has both differences with $A$ of size at least $4q$ and all other rows contain $A\cup B$.

## Why it works

CHECKED. Minimally cover $A\setminus J$ by $A\setminus D_i$. Private witnesses give the last pattern if at least $q$ rows are needed. Otherwise a large residual gives a large difference, and minimal size gives its reverse. From each difference select $q$ columns seen by a third row $C$ if possible, else $q$ missed. Exactly one seen block gives the duplicate pattern. If neither is seen, $C$ has at least $q$ columns outside the union by its size, giving the disjoint triple. If both are seen any missed column of the union gives one of the extra-column patterns.

## Limits

These must be induced patterns on the retained columns. The argument uses coordinate observations. The extension to subspaces in §5 requires a different rank argument, not checked here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Link supports on a lattice contain arbitrarily many disjoint large views.
- Dependency quantified Boolean formulas (2026-12-22) — PROVED use. After fixing the controlling pair's answers, every remaining row sees both addresses and can glue the chosen continuations.
