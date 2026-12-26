---
name: Finite witnesses for ultrametric selections
does: Bound the size of an infeasibility witness for Lipschitz selection independently of the number of scales.
use_when: A constraint at a tree leaf is a short disjunction of coordinate equalities.
kind: local-to-global
field: Online algorithms and metric geometry
status: proved
checked: CHECKED the ball recursion, maximal-flat recurrence and leaf count by hand. Did not verify the full competitive ratio.
source: https://arxiv.org/pdf/2612.40044 §5.2, Theorem 5.8, (5.1)–(5.4) and Lemmas 5.9–5.11, pp. 16–24
found: 2026-12-26
---

## Statement

PROVED. Let $T$ be a finite pseudoultrametric space, $Y_i$ nonempty finite ultrametrics for $1\le i\le k$, $k\ge1$. Each constraint at some $t\in T$ asks for at least one of at most $k$ equalities $f_i(t)=c$ with specified coordinates and values in $Y_i$. Require each $f_i:T\to Y_i$ to be nonexpansive on **all** of $T$. For a finite infeasible family some subfamily of size at most $H^H$ is infeasible, with
$$c_d=\sum_{h>d} b_h,\quad n_d=\prod_{h>d}(1+b_h),\quad
 b_d=(k+c_d^2)2^{n_d-1}-c_d^2,\quad H=\prod_{d=0}^{k-1}(1+b_d)$$
computed downward from $d=k-1$ to zero, over dimensions below $k$.

## Why it works

CHECKED. Adjoin infinitely many points to each target at one mutual and external distance above all diameters. Retracting all new points to an old one is nonexpansive and keeps any original equality. This ensures infinitely many choices of balls at each used radius. At a domain ball of diameter $r$ store the possible tuples of containing target $r$-balls. Intersect the coordinatewise images of the child sets under taking larger containing balls. This is exact since different children are at distance $r$. At zero use the disjunctions themselves.

A flat fixes some coordinates and frees the rest. A flat covered by finitely many flats lies in one of them (choose fresh values on free coordinates). Hence maximal flats canonically represent these unions. Record their counts from high dimension down. Strict inclusion strictly decreases the vector for the smaller set in lexicographic order. Surjective coordinate images cannot increase any count. In an intersection, at dimension $d$ there are at most the two old counts plus $c_d^2$ from intersecting higher flats. If all higher counts agree with one input, its higher flats survive, so its own $d$-count suffices. Thus starting at $k$, the update $M\mapsto2M+c_d^2$ is needed only when the higher vector falls strictly below both inputs, at most $n_d-1$ times along a dependency path.

In a minimal infeasible tree keep one leaf per request. A branch point strictly decreases the vector from every child towards the root, otherwise other branches could be deleted. Each successive child intersection after the first also strictly decreases it. At most $H-1$ branch points per path and $H$ children per node suffice.

## Limits

The bound grows extremely quickly. For ordinary metrics a child selection need not glue across siblings. Padding to infinite coordinate sets prevents accidental covers by finitely many proper subflats.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Dyadic blocking gives a tree but recovering a boundary state is not a bounded disjunction of coordinate equalities. If its width grows with the cut the lemma loses uniformity. No transfer identified.
