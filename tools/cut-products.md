---
name: Multiplicative labels on separating cuts
does: Force membership in a possibly gapped degree monoid from a covering of all source-target cuts.
use_when: One resource may supply several missing factors and should be charged only once.
kind: local-to-global
field: Arithmetic geometry and implication systems
status: proved
checked: CHECKED the increasing-chain argument, lcm formula and a repeated-prime failure by hand
source: https://hexagonmath.org/2612.05840v1 §3 Lemmas 3.1–3.2 pp. 5–6 and §4.3 p. 8
found: 2026-12-22
---

## Statement

PROVED. On subsets of a finite ground set assign nonzero additive submonoids $S(A,B)\subseteq\mathbb N_0$ with $S(A,\emptyset)=\mathbb N_0$, $S(A,A\cup B)=S(A,B)$ and $S(A,B)S(B,C)\subseteq S(A,C)$. A label $(T,D,m)$, $T\subsetneq D$, $0<m\in S(T,D)$, covers each cut $H$ containing $T$ but missing some of $D$. If finitely many labels cover all cuts containing $A$ but missing some of $B$, the product of their costs belongs to $S(A,B)$, as does the product for some sublist of at most $|[n]\setminus A|$ labels on ground set $[n]$.

For finite positive generating lists for every strict inclusion, let $\delta_H$ be the gcd of labels covering $H$, and $g(A,B)=\gcd S(A,B)$. If $g(A,C)\mid\operatorname{lcm}(g(A,B),g(B,C))$ for all triples, then $g(A,B)$ is the lcm of $\delta_H$ over the separating cuts (empty lcm one).

## Why it works

Start at $H=A$. While $B$ is missing choose a covering label and add $D$ to $H$. The free move from $H$ to $T$ and normalization show its cost is admissible from $H$ to $H\cup D$. It cannot be reused. Compose and use additive closure for remaining factors.

Each separating gcd divides $g(A,B)$ by the direct generators. For the reverse, fix a prime power dividing $g(A,B)$ and let $H$ consist of elements $i$ for which this power does not divide $g(A,\{i\})$. The lcm assumption and normalization imply $g(A,H)$ also lacks this power by adjoining elements successively ($g(U,U\cup\{i\})\mid g(A,\{i\})$ for $U\supseteq A$). Thus $H$ separates and every crossing cost must contain the power. This proves the claim prime by prime.

## Limits

The lcm clause needs its extra hypothesis. Costs $p^{|B\setminus A|}\mathbb N_0$ on two elements admit two steps costing $p$ but a direct cost $p^2$. In the paper disjoint cyclic fields turn label products into field degrees, and Brauer classes control larger degrees. I did not reconstruct the full realization theorem.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested. For a positive expansion indexed by crossed cuts, first check whether one object meeting several cuts carries a single multiplicative cost under composition. Reject if recombination needs independence unavailable for overlapping supports.
