---
name: Deleting coordinates by optimal marginal flags
does: Order each axis once so all prefix boxes retain a quantitative lower bound on slice rank.
use_when: Only original coordinates may be retained although the rank is invariant under basis changes.
kind: algebraic
field: Tensor rank
status: proved
checked: Codex checked simultaneous flag adaptation, squared loss, product and rounding
source: https://arxiv.org/pdf/2612.35562v1 §§2–3, Lemmas 2.1–3.2 and (6)–(7)
found: 2026-12-26
---

## Statement

PROVED. For any field and nonzero tensor in $\bigotimes_{i=1}^d F^{n_i}$, $d\ge3$, let $r$ be the minimum number of terms, each a vector on one axis times a tensor on the rest, summing to it. There exist orders of the original coordinates so that, for every integer $b\ge1$, retaining the first $\min(n_i,b)$ on every axis gives slice rank
\[
 r_b>\left((d-1)^2/r+d^2/b\right)^{-1}.
\]

## Why it works

CHECKED. In each product basis minimize $\sum p_{ij}^2$ over marginals of distributions on nonzero entries. Maximize this minimum over bases, obtaining $q$ (finitely many supports). Differentiation toward a tuple gives $\sum_i p_{i,s_i}\ge q$, equality on positive mass. Thus $1/q$ is the least squared cost of a nonnegative fractional cover over bases by Cauchy–Schwarz, attained by $p/q$. Integral covers minimized over bases equal slice rank by adapting bases to the slice spans. For a uniform simplex point $X$, use thresholds $(1-X_i)/(d-1)$ summing to one. Selection probability at weight $w$ is $\min(1,((d-1)w)^{d-1})\le(d-1)^2w^2$. Hence $1/q\le r\le(d-1)^2/q$.

Flag each axis by spans of vectors at levels $p_{ij}\ge t$. In any adapted basis old vectors expand upwards, so new support still satisfies the derivative inequalities. Maximality and equality in Cauchy–Schwarz force the same minimizing levels. Delete an original axis vector of lowest level $t$ (highest flag threshold containing it), at most $1/N$ for current length $N>1$ by dimension counting. Adapt a quotient basis simultaneously to the projected flag and its own maximizing flag by splitting successive intersections. Lift at highest possible levels and add the deleted vector. The removed marginal vector $z$ has each block sum $t$, $\|z\|^2\le dt^2$, $p\cdot z=tq$. The remaining feasible marginal $(p-z)/(1-t)$ gives $q'\le q+(d-q)/(N-1)^2$. Thus $d-q$ retains a factor $1-1/(N-1)^2$. Products down to $b$ retain at least $1-1/b$ per axis. Always shorten a longest axis and reverse the deletion orders.

## Limits

A single arbitrary basis downstairs would give the wrong direction on the maximum. The proof is existential. I did not check the higher-power optimization or extension-field variants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Slice rank of an exactly sampled boundary tensor may be large on entries carrying negligible Gibbs mass. Test robustness to deleting such entries before using it to rule out approximations.
