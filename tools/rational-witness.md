---
name: Executing a polynomial certificate without choosing a root
does: Convert a complex solution of rational polynomial identities into finite rational tables usable in a fixed linear circuit.
use_when: A small existence theorem needs effective coefficients and the final action is scalar on a fixed auxiliary algebra.
kind: computation-to-proof
field: Algebraic algorithms
status: proved
checked: CHECKED by Codex by the determinant trick, idempotent projection and faithfulness of the unit coordinate. No search was executed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-power-saving-for-the-exact-discrete-Fourier-transform-September-25-2026/main.pdf Appendix A, effective finite algebra extraction and faithful scalar simulation.
found: 2026-12-26
---

## Statement

PROVED · Given finitely many polynomials over \(\mathbb Q\) in finitely many variables, one can effectively exhibit a combination equal to 1 or give a nonzero finite commutative unital \(\mathbb Q\)-algebra \(E\) by a rational multiplication table and a simultaneous zero in \(E\). Enforce units by equations \(uv=1\). A finite list of specified idempotents can additionally be made scalar zeros or ones. For a **fixed** such certificate, linear operations over \(E\otimes\mathbb C\) with final matrix \(M\otimes1_E\) simulate \(M\) at a factor \(O((\dim E)^2)\) per operation using ordinary complex scalars and prepared multiplication tables.

## Why it works

PROVED · Let \(S\) be the polynomial quotient. Maintain monic triangular relations for variables after the first \(m\), starting with all variables free. Set the first \(m\) to zero, reduce by the monic relations and quotient by the span of each remaining generator times each basis element. A nonzero fiber works. If zero with \(m=0\), the ideal is the unit ideal. Track reductions for a certificate.

CHECKED · Otherwise the ideal meets \(R=\mathbb Q[x_1,\ldots,x_m]\) nontrivially. If \(R\hookrightarrow S\), localization at the origin still contains the local ring, yet the finite module's generators satisfy \(v=Av\) with entries of \(A\) in the maximal ideal. Multiplication by the adjugate of \(I-A\) kills them by a unit. Thus enumerating degree-bounded generator multiples eventually finds a nonzero polynomial in \(R\). A constant ends the search. For degree \(d>0\) set \(x_i=y_i+y_m^{(d+1)^i}\) for \(i<m\) and \(x_m=y_m\). Distinct monomials have distinct leading weights. Normalize the leading scalar and decrease \(m\).

For each nonzero designated idempotent \(p\), project onto \(pE\) by \(z\mapsto pz\), whose new unit is \(p\). Zeros and previous decisions survive. This turns polynomial permutation constraints into actual permutations. Use a basis beginning with the unit. Multiplication is a matrix, embedding \(z\mapsto z1_E\) is faithful, and the first coordinate reads the required scalar.

## Limits

No bound on search time or dimension. The algebra need not be a field. Implicit divisions or inequalities may be invalid. The application first fixes a tensor identity and a shear identity, then expands only this fixed algebra. Expanding a growing root-of-unity algebra too would lose the complexity saving.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, poor fit for order inequalities. For a proposed exact intertwiner require polynomial equality and explicit unit witnesses. If positivity of coefficients matters, the table alone cannot certify it.
- Matrix multiplication exponent (2026-12-26) · ARGUED, untested. A fixed complex bilinear identity can be iterated over the same algebra before expansion. Check that each leaf product incurs the table overhead only once and that output lies on the unit line.
