---
name: Two minor obstructions from one failed common basis
does: Split a failure of simultaneous base extension into two lower-order failures with an additive rank budget.
use_when: Two decompositions differ by a single marked element and a successful exchange would save one color.
kind: rigidity
field: Matroid theory
status: proved
checked: Codex checked the reachability criterion and rank recursion by hand.
source: Hexagon 2612.05900v1 [Theorem 3.1 and Lemma 3.2, pp. 5–6, applications §§2–3](https://hexagonmath.org/pdf/2612.05900v1#page=5)
found: 2026-12-22
---

## Statement

PROVED. In a finite matroid $M$ on $E$ take distinct $x,y$ such that $E-x$ and $E-y$ each partition into $k$ bases of $M$. Call this pair bad if no basis occurs in some such partition on each side. If bad and $k\ge3$, there is a single $Z$ with $y\in Z$, $x\notin Z$ such that a restriction of $M|Z$ has a bad $(k-1)$-pair and $r(M/Z)\ge1$. For $k\ge4$ a restriction of $M/Z$ has a bad $(k-2)$-pair. Thus minimum bad ranks in any minor-closed class satisfy $h_k\ge h_{k-1}+h_{k-2}$ with $h_1=1$ and absent ranks infinite.

## Why it works

Color a partition of $E-y$ by its bases $A_i$. Draw $u\to v$ in color $i$ when $u\notin A_i$ can replace $v\in A_i$. CHECKED. A shortest path effects the exchange in the union of its colors by reversing its swaps in each color. A later head in an earlier fundamental circuit would give a shortcut. Conversely an unreachable target leaves a reachable set already saturated to its rank in every allowed color. Thus any $y$ to $x$ path needs all colors.

Choose $k-2$ colors $J$ including the color of $x$. Take $Z$ unable to reach $x$ in $J$, minimizing distance from $y$ to its complement over partitions and choices. The $J$ bases split into bases on both minors. A common basis in the contraction for the last exit head versus $x$ would free a color for the exit edge, shortening this distance. Freeze the outside $J$ pieces. For one spare color $c$ minimize distance to $x$ from the set reachable from $y$ in $J\cup\{c\}$, also varying the allowed partitions. This set lies in $Z$. A common basis there for $y$ versus the first exit tail frees $c$ to be replaced by the other spare color, shortening again.

## Limits

CHECKED. The two ranks add to $r(M)$ before restriction, so with CITED small-rank inputs $h_2\ge4,h_3\ge6$ one gets $h_k\ge2F_{k+1}$ for $k\ge2$, $F_1=F_2=1$. The argument needs full bases. I did not check the separate Gröbner bound.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Wilson representation constraints need an exchange axiom. A single incompatible swap in a proposed family of flux bases defeats this encoding.
- **White's conjecture (2026-12-22)** PROVED reduction in §§1–3. A universal common basis at $k=3$ would give generation through degree three. Removing cubic generators still requires the three-base connectivity step.
