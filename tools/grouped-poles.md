---
name: Independent products from disjoint pole sets
does: Build equal-degree binary forms whose quadratic products or ordered square-times-linear products are linearly independent.
use_when: One needs many independent measurements of a single leading homogeneous term.
kind: algebraic
field: Polynomial interpolation
status: proved
checked: Codex by hand, genericity and extraction of simple versus double poles
source: https://hexagonmath.org/2612.08149v1 §2 subsection on four unknowns of small degree, first lemma
found: 2026-12-26
---

## Statement

PROVED. Over the infinite field $K=k(T)$, $k$ finite, take $n\ge2,\ b\ge n-1$. There exist monic split degree-$b$ polynomials $f_i$ with all roots simple and pairwise disjoint across the lists such that $g_i=\prod_{a\ne i}f_a$ have independent products $g_i g_j$ for $i\le j$ in odd characteristic, or independent $g_i^2g_j$ for all ordered pairs in characteristic two. Homogenize at common degree $(n-1)b$ if desired.

## Why it works

CHECKED. For each $i$ require the matrix of $1/f_j$, $j\ne i$, evaluated on the $b$ roots of $f_i$, to have rank $n-1$. Holding the other lists fixed, disjoint poles give independent functions, so evaluations off finitely many points span. The finitely many nonempty open conditions meet in the affine space of ordered roots over an infinite field. Divide a relation by the full product to power 2 or 3. The highest pole eliminates the diagonal. Multiply by $f_i$ or $f_i^2$ and restrict to its zeros. In the cubic case a term with $i$ only in second position vanishes. Full rank kills the surviving row.

## Limits

The proof needs enough roots in the field. Passing from this local construction to a polynomial system requires a separate interpolation argument through affine intersections, not checked in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The lemma separates measurements without controlling their norms.
