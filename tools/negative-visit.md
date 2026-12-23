---
name: Algebraic critical values for negative orbit visits
does: Gives a computable horizon for a strict negative visit without first computing the orbit relation lattice.
use_when: A nonstandard negative minimum might disappear when taking standard parts.
kind: logic
field: Linear recurrences and torus rotations
status: proved
checked: CHECKED by Codex, critical differential and preservation of strict sign by hand
source: https://arxiv.org/pdf/2612.33319v1#page=11 (§6.2, Lemma 6.3, pp. 11–12)
found: 2026-12-22
---

## Statement

PROVED. Let $p\ge1$ be integral, $1\le s\le p$, $0\le t\le p$ integers. Each complex $a_i,b_i$ is a root of some nonzero integral polynomial of degree and maximum absolute coefficient at most $p$, with $b_i\ne0$. Let $|w_i|=1$ and $w_i^2\overline b_i=b_i$. For $F(z)=\Re\sum_i a_i z_i$, if $F(w^m)<0$ for some integer $m\ge t$, then this occurs for $t\le m\le B(p)$ with $B$ total computable.

## Why it works

PROVED. In [finite search](finite-search.md) include the following first-order consequence of constrained minimization. For every integer relation matrix $A$ with $w^{A_j}=1$ rowwise, a negative visit gives a negative critical point on that subgroup. At such a point
$$a_i z_i-\bar a_i/z_i=\sum_j\mu_j A_{ji}.$$
In a saturated counterexample all standard iterates are nonnegative after taking standard parts. CITED Kronecker gives nonnegativity on the subgroup cut out by a finite generating set of standard relations. Those relations lift exactly since the input coordinates are algebraic.

CHECKED. Pair the displayed equation with $d\log z_i$ and sum over $i$ over the rationals. Its left gives $d(2F)$ and the right vanishes by the monomial relations. Thus the value is algebraic in characteristic zero, even if the critical point is not. Its inverse is bounded for nonzero value, so strict negativity survives, a contradiction.

## Limits

The search is qualitative in complexity. A variable unbounded coefficient height breaks the standard-part argument. The paper's formalization was not replayed.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Even a finite character truncation with growing algebraic complexity would not give a cutoff-independent visit horizon.
