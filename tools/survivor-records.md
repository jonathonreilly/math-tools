---
name: Logarithmic abundance from future minima
does: Eliminates injective exceptional orbits from a subsequential bound on the count of strict future minima.
use_when: One-step growth is bounded but record times may be arbitrarily far apart.
kind: counting
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex by hand for the ratio bound, inverse criterion and absence of merging. No catalogue or Lean replay.
source: https://doi.org/10.5281/zenodo.25643840 §§1–5 pp. 1–4, Theorems 1, 3, 4 and Corollary 2
found: 2026-12-28
---

## Statement

**PROVED.** Let $T:\mathbb N_{>0}\to\mathbb N_{>0}$ satisfy $T(x)\le Rx$ for $R>1$, and $C$ be forward invariant. Put $P=\{x\notin C:\ T^j(x)>x,\ T^j(x)\notin C\text{ for all }j\ge1\}$. An injective orbit avoiding $C$ with minimum $v_0$ implies
$$|P\cap[1,X]|\ge1+\lfloor\log(X/v_0)/\log R\rfloor\qquad(X\ge v_0).$$
For a root $y\in P$, attach all $x<y$ with $T^k x=y$, $k\ge1$, and $T^i x>y$ for $0<i<k$. Every vertex belongs to $P$, and the reverse tree has no repetitions. Minimum child counts $b_j$ at depths $j<d$ force at least $\sum_{i=0}^d\prod_{j<i}b_j$ survivors through height $y$.

## Why it works

**CHECKED.** After each minimum take the unique minimum of the remaining tail. Its value increases strictly and is at most the immediate successor, even if its arrival is delayed. Each reverse edge is certified by this same unique next minimum. Values decrease towards children, so no vertex reaches the root in two different numbers of edges.

**PROVED.** For $T(mq+r)=a_rq+b_r$ with positive integer slopes and positive outputs, fix a residue itinerary. Intersect its successive congruences and strict intermediate inequalities to obtain an empty set or a progression $x_0+Hj$, $0\le j\le J$ with a possibly infinite cap. Its image has form $y_0+dj$ with integer stride, so check range and divisibility before reversing. A finite collection of unbounded image progressions contributes $\sum 1/d$ to mean incoming degree if each word is counted once.

## Limits

**CHECKED.** Average degree over all integers does not control degree on $P$. A finite-horizon test cannot certify membership in $P$. Repeating orbits require separate exclusion.

## Tried on

- Collatz conjecture (2026-12-28). **ARGUED, open.** A subsequence with survivor count divided by log height tending to zero would suffice for the injective branch. Mere density zero also allows a geometric progression.
- Yang–Mills (2026-12-28). **ARGUED.** No deterministic integer successor for pressure defects has been exhibited.
