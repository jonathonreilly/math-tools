---
name: Reducing prime-sized residue determinants to three fixed matrices
does: Turn a two-shift Frobenius expansion of growing matrices into three determinant tests of fixed size.
use_when: A rational two-sheet parametrization makes digits come in pairs related by reversal.
kind: computation-to-proof
field: Arithmetic of special values
status: proved
checked: CHECKED by Codex for the two polynomial bases, digit relation and block determinant. The three numerical determinants in the paper were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/paper.pdf (§4, reciprocal polynomial bases, Frobenius extraction and residue blocks) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/build/sections/nonvanishing.tex#L45-L277
found: 2026-12-26
---

## Statement

**PROVED** For an odd prime \(p\) work over \(\mathbb F_p\). Set \(t=2w/(1+w^2)\), \(E(t)=(1-t^2)^{(p-1)/2}\). There are \(p\times p\) matrices \(a,b\) with
\[
 E(t)w^i=\sum_{\ell=0}^{p-1}t^\ell(a_{\ell i}+w^p b_{\ell i}),\quad
 \det a=2^{-p(p-1)/2},\quad b=a\Pi,
\]
where \(0\le i<p,\ \Pi e_0=0,\ \Pi e_i=e_{p-i}\) otherwise. For square matrices \(B_0,B_1\) of size \(m\) over this field,
\[
 \det(a^t\otimes B_0+b^t\otimes B_1)
 =(\det a)^m\det B_0
 \{\det(B_0+B_1)\det(B_0-B_1)\}^{(p-1)/2}.
\]
Superscript \(t\) on a matrix denotes transpose.

## Why it works

Use the space of polynomials reciprocal about degree \(p-1\). Both \(U_\ell=(2w)^\ell(1+w^2)^{p-1-\ell}\) and \(Q_i=w^i\sum_{j=0}^{p-i-1}w^{2j}\) give triangular bases by lowest degrees. Expand \(Q_i=\sum_\ell a_{\ell i}U_\ell\). For \(i>0\), \(Q_i+w^p Q_{p-i}=w^i(1-w^2)^{p-1}\) by the finite geometric sum in characteristic \(p\). Use zero second term at \(i=0\). Divide by \((1+w^2)^{p-1}\). The two terms encode the base row and its successor.

## Limits

**CHECKED** Multiply on the right by \((a^t)^{-1}\otimes I\). Each nonzero pair leaves the block matrix with \(B_0\) on both diagonals and \(B_1\) off diagonal. Sum and difference diagonalize it even if the two blocks do not commute. Division by 2 is essential to this argument. The source obtains \(m=48\) only after clearing poles and matching the column filter modulo \(p\). New shifts need their own reduction.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Reflection can pair indices but does not supply a Frobenius identity or a bound on the total trace.
- **ARGUED** Irrationality of \(\zeta(5)\), open. Test for closure on a bounded number of successor rows after reducing a proposed mixed determinant modulo the scale prime.
