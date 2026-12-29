---
name: Signed cancellation of reciprocal volumes with missing rows
does: Cancel a large common determinant contribution between opposite comparisons while paying only for the missing fraction of the row space.
use_when: Two arithmetic constructions read the same determinant ratio and the easier estimate controls only part of a basis.
kind: comparison
field: Arithmetic heights
status: conditional
checked: Codex checked the multiplier cancellation and missing-rank sign by hand. The arithmetic constructions of the two allowances and their compatibility were not verified.
source: https://doi.org/10.5281/zenodo.25654200 (Volume I §§530.1–532.2, pp. 1820–1825, equations (530.2)–(532.1))
found: 2026-12-26
---

## Statement

PROVED final implication in the reconstruction. CHECKED abstract form. Let \(R\) be invertible in a commutative group with a signed cost \(h\) satisfying \(h(XY)\le h(X)+h(Y)\) and \(h(1)\ge0\). Let \(D>0,\ 0\le n\le D,\ D-n\le\epsilon D,\ C\ge0,\ b\le L\). Put \(u=H-M+L\). If
\[
 h(R)\le nu+2\delta+Db,\qquad
 h(R^{-2})\le 2D(2L-H),\qquad -u\le C,
\]
then \(M\le4L+2\delta/D+\epsilon C\). The two readings of \(R\) must have identical metrics and normalizations. The proof only needs subadditivity on these specific products.

## Why it works

CHECKED. Apply the lower bound to \(R^2 R^{-2}=1\). This forces \(D(H-3L)\le nu+2\delta\). Now \(nu=Du+(D-n)(-u)\le Du+\epsilon DC\). Cancel \(DH\) and divide by \(D\). Replacing \(n\) by \(D\) without this correction would give a false upper estimate whenever \(u<0\).

CITED arithmetic implementation. Choose the independent rows and their completion before varying the embedding. The reciprocal family uses the same chain restricted to the same space. An inverse-square scalar correction already has its square in its definition and enters to power \(D\). Multiply the common nonzero multipliers used for the local bounds with their prescribed powers. Once only the constant family remains, the norm of the algebraic multiplier is a nonzero rational. The product formula applied to that norm prevents a negative total allowance. An independent optimal row choice for each reading would leave a ratio in place of one.

## Limits

CHECKED. In the source application \(\epsilon=4/b^2\), \(C=x^{99} b^2\), \(L=L_0\), \(M=m\mathcal R\) and \(\delta\le5D\log(1+b^2)\mathcal B\). This gives \(m\mathcal R\le4L_0+4x^{99}+10\log(1+b^2)\mathcal B\). These inputs, including the upper estimate for \(-u\), are hypotheses of this extraction. Individual signed allowances need not be nonnegative.

## Tried on

- Dirichlet zero exclusion (2026-12-26). CITED use in §533. One needs a one-sided discrepancy estimate for every admissible cutoff before using [the Laplace selection](laplace-window.md). This local deduction does not verify the claimed global proof.
- Yang–Mills (2026-12-26). ARGUED. For determinant comparisons of two blocked actions first match the restricted subspaces and bulk normalization. A single omitted mode of unknown or cutoff-growing negative log weight can absorb the target saving. There is no identified arithmetic product formula for the Wilson integral. No direct gap estimate.
