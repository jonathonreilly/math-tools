---
name: Fixed-area triangles in a tensor orbit
does: Minimize all positive amplitude powers at once for real seven-product 2 by 2 matrix multiplication.
use_when: A change of basis acts in primal and dual pairs on rank-one matrix factors.
kind: bound
field: Tensor complexity
status: proved
checked: CHECKED by Codex by comparing the two Gram matrices and the twelve triangle products.
source: https://arxiv.org/abs/2612.39951 Appendix A Theorem A.4 pp. 16–18, Table A.2
found: 2026-12-26
---

## Statement

PROVED using CITED de Groote classification. For each exact seven-term real decomposition of \(2\times2\) matrix multiplication let \(\lambda_i\) be the product of the three factor Frobenius norms in term \(i\). Then for every \(p>0\),
\[
 \min\sum_{i=1}^7\lambda_i^p=2^{3p/2}+6(4/3)^{3p/2}.
\]
One optimizer works for all \(p\). For a depth cost \(p=2/L\) compare directly with eight unit terms.

## Why it works

Use the standard Strassen basis with the first triple all identities and the gauge action
\((U,V,W)\mapsto(X^tUY^{-t},Y^tVZ^{-t},X^{-1}WZ)\)
in output-matrix convention. Scalars cancel so take absolute determinants one. The first term costs at least \(2^{3/2}\) in amplitude by singular values. Factor the other six matrices per leg into vector pairs. Across each of \(X^t,Y^t,Z^t\) the vector list is, up to sign, two copies of \(e_1,e_2,e_2-e_1\). For the inverse actions replace the difference by a sum. Each triple is a triangle of area \(1/2\). Multiplying its three area formulas and using concavity of log sine gives length product at least \((2/\sqrt3)^{3/2}\). Twelve triangles give \(\prod_{i=2}^7\lambda_i\ge(4/3)^9\). Now use AM–GM only on these six.

CHECKED. Take \(X=Y=Z\) with \(XX^t=(2/\sqrt3)\begin{pmatrix}1&1/2\\1/2&1\end{pmatrix}\). The inverse Gram has opposite off-diagonal sign and the same diagonal, so both triples are equilateral and all six amplitudes agree.

## Limits

The full-rank term has a different lower bound. The orbit input was not rederived. No conclusion for border rank, other widths or the trajectory of gradient descent.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evident Wilson use.
- Matrix multiplication exponent (2026-12-26) · Untested as a conditioning test for larger fast algorithms. A cost lower bound by itself cannot bound unrestricted tensor rank.
