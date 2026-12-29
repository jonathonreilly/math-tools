---
name: Counting layered walks by nested triangular sums
does: Collapse the union of reachable transverse displacements to one lattice hexagon and difference its counts.
use_when: Each layer crossing adds a triangle or its negative and the signed imbalance is path independent.
kind: counting
field: Discrete geometry and crystal networks
status: proved
checked: Codex checked lattice saturation and shell subtraction. The general cell-neighbor construction and finite-state certificates were not replayed.
source: https://doi.org/10.5281/zenodo.25643555 §§1–2, Theorem 1, pp. 2–3 and Theorem 4, p. 10
found: 2026-12-28
---

## Statement

**PROVED.** Take layers indexed by integers. Each step connects consecutive layers. Interfaces alternate between vertical (zero transverse shift) and slanted. Crossing a slanted interface upward permits precisely the shifts $\epsilon_i T$, where $\epsilon_i=\pm1$ and $T=\{d_1,d_2,d_3\}$ with $d_1+d_2+d_3=0$ and $d_1,d_2$ independent. Reverse moves negate shifts. Choices are available at every site, with no periodic transverse identifications. For a target layer $d$ layers away, count $a,b$ positive and negative triangles on the directed monotone path and put $s=a+b$. The number of distinct sites at distance $n$ is
$$
\begin{cases}
0 & n<d\ \text{or }n-d\text{ odd},\\
\binom{s+2}{2}+ab & n=d,\\
3(s+2m)&n=d+2m,\ m\ge1 .
\end{cases}
$$
The formula includes $d=0$.

## Why it works

**CHECKED.** A slanted backtrack adds $T-T$ containing zero. All $m$ backtracks can occur on the slanted interface incident to the starting layer. Thus the displacement set at length $d+2m$ is the largest sum $pT-qT$ with $p=a+m,q=b+m$, using repeated Minkowski addition. Its points correspond bijectively to integer triples $-q\le c_i\le p$ of sum $p-q$. Uniqueness uses the fixed sum. For existence, the positive total cannot exceed $p$ since either just one coordinate is positive or at most one is negative. Likewise the negative mass is at most $q$. Fill both deficits with matching copies of the same vector. Shifting by $q$ and excluding a single overlarge coordinate gives $\binom{p+2q+2}2-3\binom{q+1}2=\binom{p+q+2}2+pq$. Subtract the length-$n-2$ count.

**PROVED** for the paper's cell graph via an additional certificate. More generally if each step contributes $p_iT-q_iT$ with $p_i+q_i\le2$, imbalance telescopes, a shortest path also minimizes total cost $\sum(2-p_i-q_i)$ and each layer permits a $T-T$ step, then the largest size in a ball of radius $n\ge d$ is $2n$ minus that minimum cost. This follows by padding the minimizing path.

## Limits

**CHECKED.** Counts are for sites, not walks. A signed potential alone does not prove that length and cost share a minimizer. With more directions, the box constraints on the coefficients may cease to suffice.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** Equal transverse displacement need not imply equal noncommuting transport. Swapping two steps around a nontrivial plaquette already breaks that identification.
