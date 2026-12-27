---
name: Recovering a bipartite determinant from diagonal probes
does: Determines a matrix and an unknown common scale from its determinant at the base point and single and double diagonal increments.
use_when: The interaction graph has a hidden sign change making a positive definite matrix have nonpositive off-diagonal entries.
kind: comparison
field: Inverse problems and arithmetic geometry
status: proved
checked: CHECKED by hand here by principal minors and inverse positivity. The bipartite extension uses the same argument as the paper's forest case.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L9415-L9445 (§13, inverse reconstruction following the forest theorem)
found: 2026-12-27
---

## Statement

**PROVED for a forest. CHECKED extension.** Let \(M\) be real symmetric positive definite of size \(d\), with nonnegative off-diagonal entries supported on a bipartite graph. For \(\lambda>0\) observe \(L=\lambda\det M\), \(L_i=\lambda\det(M+e_i e_i^\top)\) and \(L_{ij}\) with both distinct increments. The bipartition need not be given. Form
\[
 C_{ii}=L_i/L-1,\qquad C_{ij}=\sqrt{L_iL_j-LL_{ij}}/L .
\]
Then \(M_{ii}=(C^{-1})_{ii}\), \(M_{ij}=-(C^{-1})_{ij}\) for \(i\ne j\), and \(\lambda=L\det C\).

## Why it works

**CHECKED.** Factoring out \(M\) in the rank-one and rank-two updates gives \(C=|M^{-1}|\) entrywise. Conjugate \(M\) by diagonal bipartition signs to obtain \(B\) with nonpositive off-diagonals. For \(c>\lambda_{\max}(B)\), \(I-B/c\) is entrywise nonnegative and has norm less than one. Its geometric series divided by \(c\) is \(B^{-1}\ge0\), hence \(C=B^{-1}\). Sign conjugation preserves determinant.

**PROVED.** In the manuscript the forest determinant follows by deleting a leaf for the coefficient of its width and deleting both endpoints at zero width, with edge weight minus the spectral energy. Surviving widths keep their original adjustments. Positive section length after all nonnegative equal increments rules out a nonpositive eigenvalue. The inversion uses no companion. Identifying these section lengths uses the Artin input and §13.

## Limits

Unknown varying normalizations invalidate the ratios. Bipartiteness alone does not supply a determinant law for arbitrary section data. Even on a triangle the unary differences leave a constant undetermined. Near-singularity and cancellation in the square root can make numerical inversion unreliable.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), diagnostic only.** Try the formula on a positive definite quadratic approximation with adjustable local masses, taking inverse squared Gaussian partition functions. A negative radicand or wrong triple update rejects the model. Agreement for a Gaussian photon model would establish only the quadratic calculation. No determinant representation of the interacting Wilson measure is supplied.
