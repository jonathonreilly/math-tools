---
name: Selector test for ultrafilter convergence of finite blocks
does: Turn convergence in an almost-disjoint hyperspace into an infinite-intersection condition on selectors.
use_when: A candidate limit can gain new members during a transfinite construction.
kind: local-to-global
field: Set-theoretic topology
status: proved
checked: CHECKED both Vietoris implications and stability under grouping by hand.
source: https://hexagonmath.org/2612.08250v1 Preliminaries, finite intersections subsection, selector criterion and following paragraph
found: 2026-12-26
---

## Statement

PROVED. Let $\mathcal A$ be a family of infinite subsets of $\mathbb N$ with pairwise finite intersections. In $\Psi(\mathcal A)$ the integers are isolated and a neighbourhood basis at $a\in\mathcal A$ consists of $\{a\}\cup(a\setminus F)$ for finite $F$. Take pairwise disjoint nonempty finite $C_n\subset\mathbb N$ and a free ultrafilter $p$ on the indices. Set
$$K=\{a\in\mathcal A:\{n:C_n\cap a\ne\emptyset\}\in p\}.$$
In the Vietoris space of nonempty closed subsets, $C_n$ has a $p$-limit exactly when for every $D\in p$ and every choice $x_n\in C_n$ on $D$, the range meets some $a\in K$ infinitely. The limit is then $K$.

## Why it works

CHECKED. Disjointness excludes integers from a limit. The clopen sets $\{a\}\cup a$ determine membership in the limit by the hit and containment tests. If a selector misses every member up to finite error, the complement of its closure contains $K$ but misses part of every selected block. Conversely, failure of containment on a $p$-large set gives exactly such a selector. Every open set hitting $K$ contains almost all of some positive member, so disjointness gives the hit condition. The selector property itself forces nonemptiness.

## Limits

The test persists under extending the almost-disjoint family and combining disjoint groups of finitely many members by union. Old positive witnesses stay positive inside their groups. The limit set can change. It does not supply the ultrafilter or the cardinal hypotheses needed in the paper's recursion, which I did not verify in full.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no application. This topology does not control spectral weight.
- ZFC existence of a MAD family with pseudocompact Vietoris hyperspace (2026-12-26) — PROVED criterion in the source. Try meeting selector requirements on a common subsequence. A selector orthogonal to all positive traces refutes that choice of ultrafilter.
