---
name: Quadratic pivots on multiset partitions
does: Select an invertible row minor of a pair-incidence matrix even with repeated letters.
use_when: A relation counts pairs inside blocks of an unordered profile and symmetry identifies many pairs.
kind: algebraic
field: Diagonal coinvariants
status: proved
checked: Codex verified the occurrence lift, two moment sums and later diagonal. Lean checked injectivity in the five exceptional cases.
source: https://arxiv.org/pdf/2612.36169v1 pp. 9–10, Theorem 7.1, equations (5)–(6)
found: 2026-12-28
---

## Statement

PROVED · Let $D=s+a$, $s\ge2$, $a\ge2$. Order the $D$ letters of a multiset nondecreasingly. Rows are partitions into $s$ nonempty unordered blocks, columns the distinct two-letter submultisets $q$. Over the rationals put
$$N_{\rho q}=\sum_{\gamma\in\rho}\frac1{|\gamma|}\prod_c\binom{\gamma_c}{q_c},$$
where subscripts are letter counts. The following rows give a nonsingular square minor. Unlisted letters form singletons.

For $a>2$ take the first $a+2$ letters $\beta$ and use $q\mid(\beta-q)$ for every pair type in $\beta$. For $a=2$ name the first four by multiplicity and take the following rows.

| Multiset | Nonsingletons in successive rows |
|---|---|
| xxxx | xx / xx |
| xxxy | xx / xy, xxx |
| xxyy | xx / yy, xy / xy, xxy |
| xxyz | xx / yz, xy / xz, xxy, xxz |
| xyzw | xy / zw, xz / yw, xw / yz, xyz, xyw, xzw |

At each later occurrence $j$, for each newly possible pair type take that pair using $j$ and its earliest partner, plus the block of the first $a$ earlier occurrences excluding that partner.

## Why it works

CHECKED · Lift a vector of initial column values to $y_{ij}$ by giving every occurrence pair its type's value. For $a>2$ a kernel vector satisfies $(a/2+1)y_{ij}+S-d_i-d_j=0$, with $S$ the total over pairs and $d_i$ the sum at $i$. Indeed the complement counts all disjoint pairs. Summing gives $(a/2+\binom a2)S=0$. Summing at one vertex then gives $(1-a/2)d_i=0$, hence all entries vanish. At $a=2$ this step fails. The source gives absolute determinants $2,3,2,4,4$ after multiplying double-pair rows by two and triple rows by three. Each later row has only one new pair type with coefficient $1/2$.

## Limits

The table is for the exceptional block size, over characteristic zero. CHECKED · [Lean](../work/2026-12-23/b09/Pivots.lean) verifies trivial nullspace over the rationals for each rescaled system, using the possible pair types in lexicographic order for $x<y<z<w$. I did not check the determinant magnitudes or the cited Specht relation dimension. Once a relation matrix has these columns up to invertible scalings, omission of the selected coordinates gives a complement to its column space.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. The pair counts are unsigned and multiplicity symmetric. Testing on a plaquette would first require an identity independent of the cyclic order of noncommuting factors.
