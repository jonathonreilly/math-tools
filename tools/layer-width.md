---
name: Approximation numbers through a finite collar
does: Turn one fixed contraction after rank removal per layer into a stretched exponential width bound with a stopping scale.
use_when: A restriction factors through intermediate solution spaces and short layers cost more rank.
kind: multiscale
field: Kinetic theory
status: proved
checked: Codex checked the rank addition, integer cutoff and failure of a floor to bound a trace.
source: https://arxiv.org/pdf/2612.36137v1 pp. 17–19, Lemma 4.1 and Proposition 4.4
found: 2026-12-28
---

## Statement

PROVED · Write $a_i(B)=\inf_{\operatorname{rank}R<i}\|B-R\|$. Suppose a contraction $T$ can, for each integer $1\le J\le d/r_0$, be factored into $J$ successive restrictions on nested solution spaces across width $d/J$, where $d>0$ and $0<r_0\le d$. Each restriction $B$ has $a_{n_J}(B)\le e^{-1}$ for an integer $1\le n_J\le C(J/d)^a$, $a>0$, $C>0$. Then for $N\ge1$,
$$a_N(T)\le \exp\left(1-\min\{(Nd^a/C)^{1/(1+a)},d/r_0\}\right).$$
The same proof works with no stopping scale when factorizations exist for every $J$.

## Why it works

CHECKED · For two maps $A,B$ with approximants $R,S$ of ranks $<i,<j$, approximate $AB$ by $RB+(A-R)S$. The residual is $(A-R)(B-S)$ and the rank is at most $i+j-2$. Thus $a_{J(n_J-1)+1}(T)\le e^{-J}$. Round the displayed minimum down and use contractivity if zero. For Hilbert subspaces, project approximants into the next solution space first.

In Proposition 4.4 a collision gap controls the nonequilibrium part, a negative Sobolev norm controls fluctuations of the velocity average, and cell averages give the retained ranks. I did not check all kinetic regularity estimates.

## Limits

A fixed floor times arbitrarily many singular values does not bound any finite Schatten sum. Even below the floor one needs additional summability. Removing rank $n_J-1$ does not remove the same subspace in each layer.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Open, worth trying for the tail only. Factor a normalized Wilson slab into physical subslabs and bound the rank needed to suppress unobserved modes. Test orthogonal flux and momentum modes first. More than the proposed rank with singular value above the target kills the estimate by min–max. A separate leading-mode estimate and a trace bound below the floor are essential. A free photon can also have compact finite-volume slabs.
