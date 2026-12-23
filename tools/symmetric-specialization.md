---
name: Bounding dependence in symmetric polynomial colorings
does: Bounds the probability cost of replacing several correlated specializations of a symmetric tensor by independent forms.
use_when: A random coloring must respect permutation symmetry while several edges share vertices.
kind: algebraic
field: Extremal combinatorics
status: proved
checked: CHECKED the separating functional and direct summand arguments by hand.
source: https://hexagonmath.org/2612.05745v1 §6, symmetric coloring lemma
found: 2026-12-22
---

## Statement

PROVED. Let $V$ be finite-dimensional over $\mathbb F_q$ with $q>d\ge2$. Attach $v_x\in V$ to each point. For $S\ge1$ distinct $(d-1)$-sets $E_i$ of points assume every at most $S$ vectors indexed by distinct points of their union are independent. Put $\sigma=|\bigcup E_i|$, $P_i=\prod_{x\in E_i}v_x\in\mathrm{Sym}^{d-1}V$. For uniform $G\in(\mathrm{Sym}^d V)^*$ the list $G(P_i\,\cdot)$ is uniform on a linear subspace of $(V^*)^S$ of codimension at most $S\sigma$. Fixed translations give the affine version. An event of probability $p$ for independent uniform forms has probability at most $q^{S\sigma}p$ for this list.

## Why it works

CHECKED. To separate $P_i$, pick one point of $E_j\setminus E_i$ for each $j\ne i$. Their vectors span a space containing no vector of $E_i$ by the hypothesis. In its annihilator avoid the at most $d-1$ proper hyperplanes given by the remaining nonvanishing conditions. The functional extends multiplicatively and isolates $P_i$. Thus the products are linearly independent. Split $V=U\oplus W$ with $U$ spanned by the union. In the summand $\mathrm{Sym}^{d-1}U\otimes W$ the products $P_i w$ for basis vectors $w$ of $W$ are independent. The specialization map therefore has rank at least $S\dim W$, giving the bound and uniformity by equal fiber sizes.

## Limits

ARGUED. This comparison can be vacuous when its cost exceeds the available tail. Do the union bound over fixed ambient lists before selecting successful vertices. I did not verify the flag count producing those lists.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. There is no uniform linear sampling law on tensor coefficients after Wilson weighting.
- Multicolour Ramsey numbers (2026-12-22). PROVED source application. Use the rank cost in a simultaneous bad-pattern bound.
