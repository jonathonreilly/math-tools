---
name: Restoring omitted weights in a Pfaffian cofactor lift
does: Recover a full product of possibly repeated factors in a projected solution of an alternating system.
use_when: Both the source and the readout carry the same weights as the rows and columns of an alternating presentation.
kind: algebraic
field: Integral arithmetic and alternating forms
status: proved
checked: CHECKED by Codex using a bordered Pfaffian and singular examples. The arithmetic homotopy comparison was not rebuilt.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-two-primary-Birch-Swinnerton-Dyer-formula-in-Selmer-corank-at-most-one-October-6-2026/paper.pdf (§13, real S₃ anchor, subsection on cofactors and auxiliary traces, especially the repeated-factor lemma) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-two-primary-Birch-Swinnerton-Dyer-formula-in-Selmer-corank-at-most-one-October-6-2026/build/sections/13-real.tex#L424-L630
found: 2026-12-26
---

## Statement

**PROVED** Let \(R\) be commutative, \(B\) alternating of size \(2r\ge2\), \(\Delta=\operatorname{diag}(d_i)\), \(A=\Delta B\Delta\), \(Q=\prod_i d_i\). Use the polynomial Pfaffian adjugate \(C\) of signed two-index deletions, with \(AC(A)=\operatorname{Pf}(A)I\). For \(v=\Delta b,\ L=H\Delta\), where \(b\in R^{2r}\), \(H:R^{2r}\to M\) is linear and \(c\in M\) for any \(R\)-module \(M\),
\[
 LC(A)v+\operatorname{Pf}(A)c
 =Q\left(HC(B)b+\operatorname{Pf}(B)c\right).
\]
This holds over rings with zero divisors, including in characteristic two, with zero diagonals required.

## Why it works

Solve with the adjugate before specialising. Each matching uses every index once. A cofactor omits exactly its two deleted indices. The readout and input restore them. Corrections proportional to the Pfaffian keep all factors.

**CHECKED** Border \(B\) by the two columns \(b,h^t\), their negative transposes and a zero corner. Scaling the original indices by \(\Delta\) multiplies the bordered Pfaffian by \(Q\). Expanding along the two added indices gives the same signed bilinear cofactor contraction on each side. Taking coordinate rows and extending linearly proves the module version without division.

## Limits

Separate row and column divisibility does not imply a product on their intersections. With two weights both 2 and \(A_{12}=2\) over the integers, the Pfaffian lacks a factor 2. Even with \(A_{12}=4\), its cofactor has magnitude 1 and one missing external weight loses a factor. If \(Q\) is a zero divisor the displayed identity does not allow cancellation.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use for Wilson weights. A proposed fermionic representation must first give a common alternating matrix with both external factors and control of its sign. The two-index example kills readouts with just one weight.
- **ARGUED** Integral refinements of higher-rank Birch–Swinnerton-Dyer, open. Check product divisibility on two intersecting local modifications before attempting a global cofactor lift.
