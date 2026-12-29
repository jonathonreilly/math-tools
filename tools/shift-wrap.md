---
name: Removing a cyclic shift boundary in the Steinberg group
does: Prove that cyclic and truncated matrix substitutions agree upstairs by trapping the error in an injective rectangle.
use_when: A polynomial word is matrix-trivial but a central kernel could hide a boundary correction.
kind: algebraic
field: Algebraic K-theory
status: proved
checked: CHECKED by Codex for the suffix collection, displacement bound and triangular power argument. Lean checks wrapSeparated for the index margin. Fixed-rank stability and the complete block presentation were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/residually-finite-torsion.pdf §4, removing the wrap and graded evaluation (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/build/sections/shifts.tex#L150-L356) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/paper.pdf §6, wrap and stable torsion (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-periodic-group-September-23-2026/build/sections/kernel-torsion.tex#L269-L465)
found: 2026-12-28
---

## Statement

PROVED. Let $B$ be a unital associative $\mathbb F_2$-algebra, $t$ central, $n\ge3$. Use the Steinberg group with additive roots $x_{ij}(b)$ for distinct indices, commuting for $x_{ij},x_{kl}$ when $j\ne k,i\ne l$, and $[x_{ij}(a),x_{jk}(b)]=x_{ik}(ab)$ for three distinct indices, with $[X,Y]=XYX^{-1}Y^{-1}$. Its elementary image sends $x_{ij}(a)$ to $1+aE_{ij}$.

Let $v(t)$ have $m\ge1$ root factors of degree $\le d$ whose elementary product is the identity over $B[t]$. For $b>2(m+1)\max(1,d)$ let $C_b$ advance the column index by one cyclically from each row, and $S_b$ delete the wrapping entry. For a numerical matrix $T$ replace each polynomial argument $p$ by $p(T)$, expanding into the commuting roots from the $i$ block to the $j$ block with these entries. Then
$$W_v(C_b)=W_v(S_b)\quad\text{in }\mathrm{St}_{nb}(B).$$

## Why it works

CHECKED. Put $\delta=\max(1,d)$. Split each cyclic factor into truncated $D_i$ and wrap $F_i$ from the last $\delta$ inner positions to the first $\delta$. Extract all $D_i$ on the left. What remains is the ordered product of $D_{>i}^{-1}F_iD_{>i}$ with $D_{>i}=D_{i+1}\cdots D_m$. No two errors are used to conjugate one another.

Conjugation by one truncated factor widens each band by at most $\delta$. Each constituent advances by at most $d$. Once one endpoint changes, its new outer label prevents a second change of that endpoint in this factor. The remaining inner separation after one change exceeds $b-(2r+1)\delta>\delta$ at width $r\delta$, $r\le m$, excluding an opposite root. At final width $(m+1)\delta$ the two bands are disjoint. All error roots commute, their elementary additions multiply pairwise to zero, and each collected coefficient can be read off its matrix. Both substitutions have identity image, so the error vanishes.

PROVED consequence. For a nonnegatively graded algebra with degree zero $\mathbb F_2$, apply $a_j\mapsto a_jt^j$ to a stable central kernel element $z$ trivial at degree zero. Triangular evaluation at $S_b$ gives the identity. For large powers of two, $(C_b-1)^b=0$, so a change of basis and triangular evaluation also give $W_z(C_b)=z^b$. Thus $z$ has 2-power order.

## Limits

The width bound is for a fixed representative. The torsion corollary uses centrality and the proved triangular evaluation. Equality of matrices alone would leave a kernel element. The periodic-group paper descends torsion by extending rational homomorphisms. Finite-quotient detection needs the companion’s integral argument.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · failed as an exact identity. The disjoint-band calculation suggests comparing periodic and opened propagation at bounded degree. A Wilson loop wrapping once needs order comparable with the period. The width condition then fails and supplies no uniform tail bound.
