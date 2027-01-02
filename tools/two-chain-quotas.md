---
name: Shared budget for two chains of capped demands
does: Replace simultaneous nonlinear covering constraints by individual and cross-chain inequalities and recover a feasible allocation.
use_when: Two families of deficits are ordered coordinatewise within each family and may draw on the same resource.
kind: local-to-global
field: Combinatorial optimization
status: proved
checked: Codex checked the slack update, interval intersection and a three-chain obstruction.
source: https://arxiv.org/pdf/2612.37529v1 §3.2, p. 8, Lemma 3.3, applied in §3.3
found: 2026-12-31
---

## Statement

PROVED. Take a finite set $\Omega$, two disjoint finite index sets $I,J$, real quotas $u_i$, and nonnegative vectors $h_i$ on $\Omega$, totally ordered coordinatewise within each family. Write $|h|=\sum_o h(o)$ and $\wedge$ for coordinatewise minimum. For $g\ge0$ there exists $w\ge0$ with $|w|\le g$ and $|w\wedge h_i|\ge u_i$ for all rows iff
$$u_i\le\min(g,|h_i|),\qquad u_i+u_j\le g+|h_i\wedge h_j|\quad(i\in I,\ j\in J).$$

## Why it works

CHECKED. Necessity charges the larger covered amount to $w$ and the smaller to overlap. For nonempty $\Omega$ append zero rows of quota zero and identical dominating rows of quota $g$ with every entry at least $g$. For one coordinate put $a_i=h_i(o)$, $s_{ij}=g+|h_i\wedge h_j|-u_i-u_j$. Spend $t$, subtract it from $g$, deduct $\min(t,a_i)$ from each quota and delete the coordinate. New slack equals old slack minus distance from $t$ to the interval between $a_i,a_j$.

Expand each such interval by $s_{ij}$ at both ends. If a pair lies strictly above another before expansion, both rows dominate the corresponding lower rows everywhere. The sum of the two slacks minus the two crossed slacks equals the sum over coordinates of lengths of overlaps of the two low-to-high intervals. This covers at least the separation here. Thus expanded intervals intersect pairwise, hence jointly. Take the largest lower endpoint or zero if larger. Bottom rows enforce $t\le g$. Top rows retain quota equal to remaining budget, forcing every residual quota nonpositive at termination. Empty $\Omega$ is immediate.

CHECKED in [Lean](../work/2026-12-23/b21/Checks.lean). The lemmas `intervalSlack` and `crossSlack` verify the coordinate identities over the rationals. The intersection and induction arguments above are by hand.

## Limits

CHECKED. Three singleton families on three distinct unit coordinate vectors with quotas one and budget two pass every pair test but need three. I did not replay the paper's numerical potential certificate for its best ratio.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, untested. Could allocate a common positive error budget to nested bounds at the two volumes. Kill if two errors within a proposed chain reverse order across sectors, or if subtraction requires signed weights. Supplies no decay.
- Tree augmentation (2026-12-31). PROVED use for a link shared across a binary fork. The three-family example limits direct higher-arity rounding.
