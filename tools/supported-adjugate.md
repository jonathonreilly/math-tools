---
name: An adjugate on disjoint supports
does: Convert supported column combinations into a list of scalar approximate inverses with one fixed clearing factor.
use_when: A single minor may vanish, the entries in each column need not commute and fresh disjoint copies of the construction exist.
kind: algebraic
field: Noncommutative linear algebra and arithmetic cohomology
status: proved
checked: Codex checked the order of multiplication, the ideal and norm versions and the failure of the reverse identity by hand. The supply of supports and analytic gauge costs are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L17940-L18029 (Synthetic IV, §31, last step of the auxiliary block construction)
found: 2026-12-27
---

## Statement

**PROVED** in IV in a tower of operators. **CHECKED** algebraic form. Let \(R\) be an associative ring with unit, \(d,s\ge1\), \(\nu\in R^{d\times s}\). For each \(j=1,\dots,d\) take finitely many \(y_{jk}\in R^d,\ b_{jk}\in R^s\) and \(L_{jk}\in R\). For each \(j\), the entries of its \(y\)'s and its multipliers \(L\) commute with every such element for each other \(j'\ne j\). No commutation involving \(\nu,b\) is required. Assume, for a common central \(u\),
\[
  \sum_k L_{jk} y_{jk}=u e_j,\qquad
  \nu b_{jk}-y_{jk}\in I^d
\]
where \(I\) is a two-sided ideal, \(I^d\) here means a column of \(d\) elements of \(I\), and \(L\) acts on the left in every row. For a tuple \(\kappa=(k_1,\ldots,k_d)\), form \(Y=(y_{1k_1},\ldots,y_{dk_d})\), \(f_\kappa=\det Y\) with products in column order and \(B_\kappa=(b_{1k_1},\ldots,b_{dk_d})\operatorname{adj}Y\) with the same convention for minors. Then
\[
 \nu B_\kappa-f_\kappa 1_d\in M_d(I),\qquad
 \sum_\kappa L_{1k_1}\cdots L_{dk_d} f_\kappa=u^d .
\]
Scalars \(f_\kappa\) are common diagonal entries and need not be central. **CHECKED** in a unital normed algebra with submultiplicative norm and \(\|1\|=1\), replacing the ideal condition by entrywise errors \(\le\delta\), with \(\|Y_{ij}\|\le M\), gives entrywise residual \(\le d! M^{d-1}\delta\).

## Why it works

**CITED** IV uses the transposed Manin adjugate identity, citing Chervov–Falqui–Rubtsov, Proposition 6. **CHECKED** expand \(Y\operatorname{adj}Y\) along one row. Each chosen entry commutes with every entry of its cofactor. Restore column order. The off-diagonal expansions repeat a row and cancel in pairs. Therefore the residual is exactly \((\nu(b_{1k_1},\ldots,b_{dk_d})-Y)\operatorname{adj}Y\). Each minor has at most \((d-1)!\) products. Expand the determinant of the combined columns \(ue_j\) and move each multiplier left across *other* columns only. This proves the second formula.

**PROVED** IV first corrects a near-identity matrix on one support by a convergent \(p\)-adic geometric series there. Coordinate projection and fixed denominator clearing give \(u=p^{K'}\). The scalar loss is \(p^{dK'}\), independent of precision. **CITED** the tower presentations and comparison estimates are from the synthetic cohomology construction and IV's preceding comparison sections. They supply approximate columns and allow the repetitions on separate blocks. Its modular error uses image lengths stable under integral precomposition and addition, which is enough in the residual identity.

## Limits

Even for \(Y=\left(\begin{smallmatrix}a&0\\c&1\end{smallmatrix}\right)\), the lower left entry of \(\operatorname{adj}Y\,Y\) is \(ac-ca\). Take the two opposite off-diagonal matrix units for \(a,c\). One cannot reverse the identity or move \(f_\kappa\) through an arbitrary map. Combining the estimates numerically also costs a sum of multiplier norms. There need be no invertible single \(f_\kappa\). The list identity is useful before combination, as in [precision lifting](fresh-support-lift.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** Try to clear a fixed set of boundary channels by local insertions in disjoint slabs. First compress two such insertions to the common gauge-invariant sector and compute the commutator. If compression destroys cross-block commutation, or the number of channels grows with the cutoff, this scalarization gives no uniform control. No such spanning list was found.
- **ARGUED · Kaplansky's direct finiteness problem, untested.** In a group ring, disjoint commuting subgroup copies could give a one-sided clearing test. The missing step would still be control in the reverse order.
