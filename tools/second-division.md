---
name: A second determinant division on a constrained subspace
does: Count two successive gains in determinant valuation without computing individual elementary divisors.
use_when: A block radical is visible but unpaired rows obstruct lifting all its vectors.
kind: algebraic
field: Arithmetic determinants
status: proved
checked: CHECKED the basis and pairing argument by hand, including the mixed denominators.
source: https://arxiv.org/pdf/2612.36233v2#page=12 PDF pp. 12–15, §6, subsection on a fourth power, lattice enlargement lemma and proof of the proposition
found: 2026-12-28
---

## Statement

**PROVED, abstracted from the two applications.** Let $R=\mathbb Z_{(p)}$ for a prime $p$, $M$ finite free and $B$ a nonsingular integral bilinear form. Use “both” below to require both orders of each pairing. Suppose $Z_1,\ldots,Z_r$ are independent modulo $p$, $B(Z_i,M)\subset pR$ (both) and $B(Z_i,Z_j)\in p^2R$. Find $Y_a\in M$, $1\le a\le s$, whose reductions are independent combinations of the reductions of the $Z_i$. Require
$$ B(Y_a,M)\subset p^2R,\qquad B(Y_a,Z_i)\in p^3R\quad\text{(both)},\qquad B(Y_a,Y_b)\in p^4R. $$
Then $v_p(\det B)\ge 2r+2s$.

## Why it works

**CHECKED.** Complete the $Z_i$ to a basis over the local ring. Replace them by $Z_i/p$. This preserves integrality and divides the determinant by $p^{2r}$. The coordinates of $Y_a/p$ along those new basis vectors retain the original independent coefficient rows mod $p$. The three higher divisibilities allow another basis completion and division, now adjoining $Y_a/p^2$. The remaining integral determinant has nonnegative valuation.

**PROVED in the application.** Impose vanishing of a rational function of the squared residue at each missing square class, including zero. This costs at most one dimension per condition. Corrections to the lifts then cancel the polar contributions. This is where restricting the second division pays.

## Limits

Modular nullity alone gives neither the mixed nor the last condition. Polarizing self-pairings requires symmetry and invertibility of two unless one has a separate argument. I did not recheck the full boundary interpolation, density certificate or Lean development.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen. Haar integrals in the pressure comparison have no such local-ring divisibility estimate.
