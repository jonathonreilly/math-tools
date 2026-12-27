---
name: Cancelling unknown volume shifts by a determinant loop
does: Match the endpoints of two volume comparisons and cancel their unknown local shifts by a single global product formula.
use_when: The objects have different internal bases but comparable input determinants and equal numbers of auxiliary directions.
kind: comparison
field: Arithmetic geometry
status: proved
checked: Codex checked the loop orientation, conjugate determinant, common-rank cancellation and restoration signs. Existence of the arithmetic maps and the cohomological product formula are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L52090-L52335 (Synthetic III, §§86–90, relative volumes)
found: 2026-12-27
---

## Statement

**PROVED**, algebraic core. For two lists \(X,Y\) let \(a_i:L_i\to U_i\) be global isomorphisms of volume lines, and \(b_{i,v}\) local identifications with the same endpoints. Let shifts on local loops be additive real translations, invariant under conjugation, and suppose every global loop used has absolutely summable shifts of sum zero. Put \(\rho_{i,v}=\mathrm{shift}(b_{i,v}^{-1}a_{i,v})\). If global isomorphisms \(h:L_X\to L_Y,\ k:U_X\to U_Y\) satisfy \(k_v b_{X,v}=b_{Y,v}h_v\) at every place, then
\[
 \sum_v(\rho_{X,v}-\rho_{Y,v})=0.
\]
Hence if \(P_i(z)=\log B_i+r_i\gamma(z)+\sum_v\rho_{i,v}+o(1)\) in planar density at zero, \(B_i>0,\ r_X=r_Y\), the difference tends in that sense to \(\log(B_X/B_Y)\). Density means the bad area fraction tends to zero at every fixed tolerance.

## Why it works

**CHECKED.** Follow \(h^{-1}a_Y^{-1}ka_X\). Substituting both local paths gives the identity. The forward substitution adds the \(X\) shift and the reverse one subtracts the \(Y\) shift. The product formula applies to the actual loop.

**PROVED** for products of abelian varieties over \(\mathbb Q\) geometrically isogenous by \(f\) and of equal rational rank, work with the same section realization, punctures, marks, \(f\), an integral multiple of its inverse and all conjugates. Repeat both lists over the automorphisms of a finite Galois field of definition. Now the Lie determinant is \(q=N(\det df)\in\mathbb Q^\times\). On the other end scale one reference coordinate by \(q\) (use identity in dimension zero). Both local shifts agree even at primes dividing the degree. Divide by the repetition count. The marked torus terms cancel by equal rank. Restoring the omitted factors subtracts their log inverse values and leaves the ratio of full predicted BSD volumes.

## Limits

**CITED** the loop sum uses Synthetic II §7. Local inverses that have no global inverse can incur a cohomological correction. The period and lattice input is [the common path calculation](height-period-index.md). III §88 needs equality of disk Euler characteristics plus growth and decay to remove harmonic ambiguity. A relative formula still leaves a constant per geometric class. IV §§26–32 construct the extra global coordinates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** Compare sixteen small tori to one doubled torus in the very same blocking convention. A bulk density cancels by volume. Test a covariant change of boundary frames on one winding observable before treating the residual as a closed loop. Different holonomies or an unmatched interface determinant survive. No Wilson product formula is supplied.
- **ARGUED · Beilinson conjectures, open.** Compare regulator lattices after restriction of scalars. First check that the inverse on the determinant line descends with no torsion defect.
