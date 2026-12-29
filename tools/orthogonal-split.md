---
name: Orthogonal assignment of overlapping positive matrices
does: Charge the squared size of every incorrectly assigned compression to pairwise trace overlaps independently of ambient dimension.
use_when: An exact sum of matrix squares needs a separate row subspace for each label.
kind: bound
field: Semidefinite complexity
status: proved
checked: CHECKED by Codex by block multiplication and a balanced recursion giving a smaller constant on paper.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf §3, orthogonal splitting.
found: 2026-12-26
---

## Statement

PROVED · For \(L\ge1\) real symmetric positive semidefinite matrices \(A_z\) on the same finite-dimensional Euclidean space there are orthogonal projections \(P_s\), possibly zero, summing to the identity with
\[
 \sum_z\sum_{s\ne z}\|P_s A_z P_s\|_F^2
 \le C_L\sum_{z\ne z'}\operatorname{tr}(A_z A_{z'}).
\]
Pairs are ordered. The paper gives \(C_L=2^{L-1}\).

CHECKED · A balanced recursion gives \(C_L=2^{\lceil\log_2 L\rceil-2}\) for \(L\ge2\), and zero for \(L=1\). This refinement is my derivation.

## Why it works

PROVED · For two group sums \(A,B\), split at the nonnegative spectrum of \(A-B\) with projections \(P,Q=I-P\). The off-diagonal blocks of \(A,B\) coincide. Positivity on the diagonal blocks gives
\[
 E=\|PBP\|_F^2+\|QAQ\|_F^2\le\operatorname{tr}(AB).
\]
For individual matrices the new overlap after compression by \(P\) is \(\|A_i^{1/2}P A_j^{1/2}\|_F^2\). Substitute \(I-Q\) and use twice the sum of the two squared norms. The paper peels one label at a time.

CHECKED · Instead split the labels into groups of sizes \(\lfloor L/2\rfloor,\lceil L/2\rceil\) and recurse on both retained spaces. Let \(D\) be the sum of squared norms of the individual wrong-side compressions. Their ordered within-group cross traces sum to \(E-D\). Finer orthogonal compressions charge these misplaced matrices at most \(D\). If \(O\) is the original ordered within-group overlap, the retained groups' combined ordered overlap is at most \(2O+2(E-D)\) by the preceding substitution on each side. With child constant \(C\ge1/2\), total error is at most
\[
 D+2C(O+E-D)\le2C(O+\operatorname{tr}(AB))
 \le 2C(O+2\operatorname{tr}(AB)).
\]
The two-label base has \(C=1/2\) since the cross pair is counted twice. Use the larger child's bound on both sides, even when the smaller child is a singleton. The depth is at most \(\lceil\log_2 L\rceil\).

## Limits

Use the unpadded recursion for non-powers of two. Merging subspaces can restore off-diagonal blocks. Projection cost controls compressed squares, not the sum of all off-diagonal operator norms. The constant says nothing about the absolute size of the overlaps.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested as a diagnostic. Apply to a fixed finite collection of reflected sector Gram matrices. Check normalized cross traces and then the second largest sector weight. Two equal orthogonal sectors already have zero error and purity \(1/2\), so a separate dominance estimate is essential.
