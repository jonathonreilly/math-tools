---
name: Sign probes on matching-supported quadratics
does: Detect a nonzero quadratic coefficient with probability at least one half per full measurement.
use_when: Each observed entry is a signed sum of pair products and no variable occurs twice in that entry.
kind: computation-to-proof
field: Tensor tests and nonassociative algebra
status: proved
checked: Codex checked the sign involution and row projection bound. No enumeration or formal replay.
source: https://github.com/josaum/sedenion-pg32/blob/f90cdb13ac5dcb10476cbd81b9c2315aa8576128/preprints/Heptagon-Stability/HeptagonStability.pdf §§6–7, pp. 7–8
found: 2026-12-28
---

## Statement

**PROVED** for real Cayley–Dickson multiplication. **CHECKED** for the following abstraction. Let $R(x)$ be a finite real matrix on $p$ signs, each entry a sum $\sum_{\{i,j\}\in M}b_{ij}x_ix_j$ over a matching $M$ that may depend on the entry. If any coefficient is nonzero, $R(x)\ne0$ on at least half the uniform sign vectors. Any one assignment and all $p$ single flips decide identity. With an independent uniform sign column $y$ of the appropriate size, $\Pr[R(x)y\ne0]\ge1/4$.

## Why it works

**CHECKED.** In an entry with a nonzero pair, flip one endpoint. Only that term changes, so at most one member of each pair of assignments can pass. Conditional on a nonzero matrix, fix all signs of $y$ except one with a nonzero coefficient in a chosen nonzero row. At most one choice annihilates the row.

**PROVED** in the paper use $R(x)=(\sum x_i L_i)^2+\sum x_i^2 I$ with the [imaginary left shifts](ambient-pair-test.md). For fixed input and output the displacement fixes $i\mathbin{\rm XOR}j$, hence a matching. Nonzero coefficients detect failure of ambient freedom. Flattening singular values miss the signs since the XOR fibres give disjoint supports of equal sizes.

## Limits

**CHECKED.** A single entry $x_1x_2+x_3x_4$ gives equality. Dropping the matching condition permits $(x_1+x_2)(x_3+x_4)$, nonzero on only one quarter. Exact zero detection is assumed. A random trial can disprove an identity. A passing trial leaves the identity open.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Check a proposed exact cancellation among paired centre signs in a truncated expansion. Reject the test if two terms of one measured channel share an endpoint. Even success for an identity leaves the full remainder uncontrolled.
