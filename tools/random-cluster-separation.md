---
name: "Separation of two large random clusters by a vertex test"
does: "Control a rare event on a separator even after conditioning on two distinct large clusters."
use_when: "Conditioning is neither increasing nor decreasing because a new edge can merge the two witnesses."
kind: "comparison"
field: "Percolation"
status: "proved"
checked: "Scan author checked the active-colour split, exponent and implication for a midpoint event, without redoing the full field induction."
source: "Wu and Yang, https://arxiv.org/pdf/2612.37386#page=2, Theorem 1.2 and §§5.1–5.5."
found: 2026-12-23
---

## Statement

Take the random-cluster law with $1<q<2$ on a finite graph with arbitrary bond probabilities in $[0,1]$. Give vertices nonnegative masses. Call an open cluster large if its total mass is at least $n>0$. For arbitrary vertex subsets $A_-,A_+,S$, let $D$ require distinct large clusters hitting $A_-,A_+$ respectively and $V$ require all clusters hitting $S$ to be small. Then $P(D\cap V)\le P(D)P(V)^{((2-q)/500)^2}$.

## Why it works

Mark clusters active independently with probability $1/q$. An active cluster then has weight one and two such clusters can merge without changing that factor. At a forced active root, shift the deletion field at the other endpoint by $x$ and compensate the contraction coefficient by $1-e^x$. The source matches the shares in one Hölder step and controls the remaining fields by induction. If the power of $P(V)$ is at most $1/5$, then $4P(D)/5$ is bounded by the sum of the two analogous probabilities across $S$.

## Limits

At $q=2$ this exponent gives no gain. Even away from two it requires a very small avoidance probability. Positivity and the cluster-colouring rule are essential to this proof.

## Tried on

- Yang–Mills mass gap (2026-12-23). Untested. A two-valued center label alone supplies neither the cluster measure nor an adjustable merger of weight one. Check this before using the separator estimate.
