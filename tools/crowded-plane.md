---
name: Finding full interpolation rank on the first crowded plane
does: Select a lower-dimensional affine slice where polynomial–exponential evaluations have full row rank.
use_when: Many projected lattice points may concentrate on a proper affine subspace.
kind: algebraic
field: Diophantine geometry
status: proved
checked: CHECKED here by hand, enlargement, translation stabilizers and plane caps
source: https://arxiv.org/pdf/2612.32603v1 §3 pp. 12–13, Lemma 3.1
found: 2026-12-22
---

## Statement

PROVED. Let $B=-B$ be a compact convex body in $\mathbb R^5$, $\Gamma=B\cap\mathbb Z^5$, $\pi:\mathbb Z^5\to\mathbb Z^3$ additive and injective on $\Gamma$, and $u:\mathbb Z^5\to\mathbb R_{>0}$ an injective multiplicative character. If integers $H>32^5$, $D\ge1$ satisfy $|\Gamma|>4H^3D$, there exist $1\le h\le3$, a real affine $h$-plane $W$ and a projection $p$ onto $h$ coordinates bijective there, for which
\[
 \left[\binom{p\pi(v)}{\alpha}u(v)^l\right]_
 {|\alpha|\le H,\ 0\le l\le D\,;\ v\in(5B/4)\cap\mathbb Z^5,\ \pi(v)\in W}
\]
has full row rank. Multi-indices are nonnegative integers, binomials multiply by coordinate.

## Why it works

Choose the smallest dimension exceeding the cap $K_0=1$, $K_i=(i+1)H^iD$ for $i>0$. A largest residue class modulo 32 in that slice, translated to contain zero and divided by 32, gives $S$ of size $>K_h/H$. CHECKED $T=S-S\subset B/16$, so $h+1$ added differences stay inside the allowed enlargement and preserve the affine slice.

A row dependence gives a polynomial of bidegree $(H,D)$ vanishing there in $\mathbb C^h\times\mathbb C^\times$. Intersect its translates over $(h+1-i)T$ in the product group for $i=0,\dots,h+1$. For each original evaluation, look at maximal component dimension meeting its translate of $S$. It repeats at successive stages, forcing a whole family of translates of a component. The source bounds their total degree weight by $K_h$ via Hilbert growth. A nonvertical positive-dimensional component has weight at least $H^r$ in dimension $r$ and all its translates are distinct. Indeed invariance under $(v,\eta)$ with positive $\eta\ne1$ forces every vertical fibre by comparing growth of the distinct exponentials $\eta^{ln}$ with polynomial coefficients. A vertical cylinder has weight at least $rH^{r-1}D$. Unless its base is affine linear, its translation stabilizer has dimension at most $r-2$, so at most $K_{r-2}$ choices coincide. Both counts exceed the budget. Only points and affine cylinders remain, each covering at most its weight by the lower-dimensional caps.

## Limits

I did not independently rebuild the Hilbert growth bound across successive component cuts. The procedure chooses the slice. The enlargement and strict density threshold fund the translates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A lower rank certificate on a selected slice does not control an upper bound on the entire excited trace.
- Simultaneous Pell equations (2026-12-22) — PROVED used in the paper before estimating the determinant. Check multiplicative independence before extending to another family.
