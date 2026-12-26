---
name: Additivity of cherry cost under disjoint restrictions
does: Budget several hidden subfunctions against one exact decision tree even when they occur under different pins.
use_when: Independent blocks can each be exposed without fixing any coordinate in their union.
kind: bound
field: Learning theory
status: proved
checked: CHECKED the root split and the exceptional cherry case by induction.
source: https://hexagonmath.org/2612.08264v1 §7.1 Deferring several inputs, additivity lemma
found: 2026-12-26
---

## Statement

PROVED. Count one cherry wherever both children of a query are leaves. Minimize this count over the binary decision trees computing a finite Boolean function $F$ exactly, and call the result $V(F)$. Constants cost zero. Fix a set $P$ of coordinates. Suppose for each $j$ some setting of the complement of $P$ leaves precisely $J_j$ on $P$, and the $J_j$ have pairwise disjoint supports. Then
$$\sum_j V(J_j)\le V(F).$$
In particular the sum is at most half the number of leaves of any exact tree. In an increasing gate, a set of slots can be simultaneously deferred if every minimal forcing set of either sign uses at most one of them. Under any setting of the other slots only a constant or one projection can remain.

## Why it works

CHECKED. Fix a witness for each restriction. An exterior root query partitions witnesses. A query in $P$ affects at most one function. If all the others cost $a$ together and the two affected cofactors cost $b$ in total, the subtrees pay at least $2a+b$ by induction. The target costs at most $a+\max(1,b)\le\max(1,2a+b)$, using integrality. The extra one covers a root cherry. If no function changes one subtree suffices. For the gate criterion, lift a residual minimal forcing set by adjoining fixed inputs of its sign and minimizing. Each live sign thus has a singleton certificate and opposite singletons must intersect.

## Limits

Separate witnesses must leave the entire common set free. Repeating the same projection twice violates the bound without disjointness. This controls branching cost, not query depth. The full learning result also needs module factorization and prediction prices, not checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Boundary restrictions expose correlated functions and the target is a trace.
- Monotone decision tree learning (2026-12-26) — ARGUED try the same accounting for a larger gate family. Two live marked inputs in a residual section kill projection-based deferral.
