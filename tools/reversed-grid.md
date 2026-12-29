---
name: Reciprocal pairing in grid avoidance
does: Avoid affine constraints with a list cost per pair by making a top coefficient a sum of squares.
use_when: The two types of forbidden equations swap coefficients while their constants differ freely.
kind: construction
field: Additive combinatorics
status: proved
checked: CHECKED coefficient extraction and interpolation by hand. The optimized list bounds were not checked.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/paired-rulers/paper.pdf Theorems 4–5, pp. 6–7
found: 2026-12-28
---

## Statement

PROVED. On a finite product of nonempty finite sets $A_i$ of distinct real list entries, partition forbidden equations into pairs $aX_i+bX_j=u,\ aX_j+bX_i=v$ ($i\ne j,\ a\ne0$), and single equations $\sum_{i\in U}a_iX_i=u$ with nonzero linear part. Charge a pair one to each of $i,j$ and a single one to each member of $U$. If $|A_i|$ exceeds the total charge $d_i$ for every $i$, a grid point avoids all equations.

## Why it works

CHECKED. Use one linear part per group in $P$. Pair it with its reverse in the charged exponent box. A single requires the auxiliary factor $\sum_{i\in U}a_i\prod_{j\in U-\{i\}}X_j$. Thus the product of affine constraints and auxiliary factors has top part $X^dP(X)P(X^{-1})$. Its coefficient at $d$ is $\sum_\alpha [X^\alpha]P\, [X^\alpha]P>0$. Trim each grid to $d_i+1$ points. Sum evaluations divided by the product of one-variable Lagrange denominators. This extracts exactly that coefficient since every other monomial is deficient somewhere.

## Limits

CHECKED. Over complex scalars the sum of squares can vanish. For the pair with a = 1 and b = i the coefficient is zero. No assertion here about solvability in that case.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Reciprocal pairing alone does not bound a positive integral by its constant coefficient.
