---
name: Equal cores with a saturated remainder
does: Pack equal independent masses while capping the maximum independent mass left over by the very same value.
use_when: A balanced fractional partition needs both a large protected part and a sparse residue.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex through the multiplicity of the minimum and the weighted edge count.
source: https://arxiv.org/pdf/2612.40887v1 §4.1 Lemma 4.2 and Proposition 4.3, pp. 11–13
found: 2026-12-26
---

## Statement

PROVED. In a finite simple graph on $n>0$ vertices, let $a$ be the maximum common mass of $k+1$ nonnegative vectors supported on independent sets whose sum is at most $\mathbf1$ coordinatewise, $k\ge1$. Mass is the coordinate sum. There are $k$ such vectors $x_j$ of mass $a$ with $y=\mathbf1-\sum x_j$ satisfying $\alpha(y)=a$, where $\alpha(y)$ is the maximum $y$-mass of any independent set. Supports may overlap.

If the graph is triangle-free then $p_j=x_j+y/k$ have mass $n/k$, sum to $\mathbf1$, and for $Q(z)=\sum_{uv\in E}z_uz_v$,
\[
 Q(p_j)\le a(n-a)/k^2\le n^2/[k(k+1)^2].
\]

## Why it works

CHECKED. Maximize the sorted ascending list of the $k+1$ masses lexicographically on a finite union of compact polytopes. The minimum equals $a$ by scaling. Set aside one smallest vector. Shrink all others linearly toward mass $a$ on their original rays. Before the endpoint the residual capacity contains the set-aside vector. If it supported a heavier independent vector, replacing the set-aside one would decrease the multiplicity of the minimum without lowering it, contradicting optimality. Continuity gives the endpoint. In a triangle-free graph every neighborhood has $y$-mass at most $a$. Counting from outside a maximizing independent set gives $Q(y)\le a(n-ka-a)$, while the mixed term before division by $k$ is at most $a^2$. Combine and use $a\le n/(k+1)$.

## Limits

The packing argument also works with any fixed nonempty family of allowed supports covering at least one vertex, with the maximum over that family. The edge bound needs independent neighborhoods. Integrality needs another argument.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. Fractionally independent link sets could be scheduled for updates, but an update schedule alone cannot control a transfer trace. Test on the identical conflict graph for U(1).

- Erdős’s sparse half problem (2026-12-26), untested. Two equal parts here give only $n^2/18$, above the $n^2/50$ target. Look for extra saving in the mixed term.
