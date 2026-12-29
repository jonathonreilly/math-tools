---
name: Common positive lifts with a variance cost
does: Represent positive matrices in a common factor space and charge the weighted nonconstant component to Frobenius variance.
use_when: A worst-case sum over labels is expensive and averages of squares must stay positive.
kind: construction
field: Semidefinite extension complexity
status: proved
checked: CHECKED by Codex by two matrix derivations. Scalar polynomial identities only were kernel checked in work/Gram.lean.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf §4 motivates the averaging problem. The variance refinement below is derived here. Prior library source https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000154-matching-no-small-sdp/tex/proof.tex#L126-L167 (three matrix lemmas).
found: 2026-12-26
---

## Statement

CITED · The earlier library statement applies to \(M\ge1\) positive semidefinite \(r\times r\) matrices \(W_s\), real symmetric or complex Hermitian. For \(\Lambda>0\), put \(p_0=e_0,\ p_s=e_0+\Lambda^{-1}e_s\) for \(1\le s<M\). One positive \(Mr\times Mr\) matrix \(W'\) of rank at most \(r\) satisfies
\[
 W_s=(p_s\otimes I)^*W'(p_s\otimes I),\qquad
 \|W'\|_F\le\|W_0\|_F+\Lambda^2\sum_{s>0}\|W_s-W_0\|_F .
\]

CHECKED · For averaging, let \(A_y\succeq0\) have any finite probability law. Write \(B=\mathbb E A_y,\ X_y=\sqrt{A_y},\ U=\mathbb E X_y,\ D=B-U^2\). For \(\lambda\ge1\),
\[
 0\preceq D\preceq B,\qquad
 \|U^2+\lambda D\|_F^2
 \le \|B\|_F^2+(\lambda^2-1)\mathbb E\|A_y-B\|_F^2. \tag{1}
\]
This version needs no reference label or inverse and no lower eigenvalue bound. In an orthonormal basis of functions of \(y\) beginning with 1, stack the root coefficients vertically, multiplying nonconstant ones by \(\sqrt\lambda\). The smaller Gram matrix of the stack is \(U^2+\lambda D\). Evaluating the basis with inverse scaling recovers each root, hence compressing the larger Gram recovers each \(A_y\) on the support.

## Why it works

CHECKED · For the first statement stack \(\sqrt{W_0}\) and \(\Lambda(\sqrt{W_s}-\sqrt{W_0})\) vertically into \(R\), and use \(RR^*\). For \(X,Y\succeq0\), diagonalize \(E=X-Y\). The diagonal of \(X^2-Y^2\) in this basis has magnitudes \(|E_{ii}|(X+Y)_{ii}\ge E_{ii}^2\). Thus \(\|E^2\|_F\le\|X^2-Y^2\|_F\). Apply the triangle inequality to \(R^*R\).

For (1), \(D=\mathbb E(X_y-U)^2\). Put \(Y=\sqrt B\). Centering minimizes squared distance after right multiplication by this **fixed** matrix. Consequently
\[
 \operatorname{tr}(BD)=\mathbb E\|(X_y-U)Y\|_F^2
 \le\mathbb E\|(X_y-Y)Y\|_F^2
 \le\mathbb E\|A_y-B\|_F^2 .
\]
For the last inequality \(X^2-Y^2=XE+EY\) and the cross inner product is \(\operatorname{tr}(E X E Y)\ge0\). Independently, in the left eigenbasis of \(X\) and right eigenbasis of \(Y\), compare \((a-b)^2 b^2\le(a^2-b^2)^2\) entrywise with weight equal to the squared basis overlap. No commutation is needed. Since \(\operatorname{tr} D^2\le\operatorname{tr}(BD)\), expand \(\|B+(\lambda-1)D\|_F^2\). The two scalar remainders are checked by rootPair and rootStep in the batch Lean file.

## Limits

The variance controls the **weighted Gram**. It gives no Lipschitz estimate for the bare root at zero. Evaluating at a rare label can amplify errors. Formula (1) is a hand derivation inspired by the paper, not a theorem attributed to it. See [product smoothing](gram-smoothing.md) for iteration.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open for the full-trace route. Use positive conditional seam matrices and charge the loss of their common root at one reveal by their matrix variance in a single normalization. Test on a conditional law concentrated on two orthogonal sectors. With equal masses \(B=I_2/2,\ U=I_2/2,\ D=I_2/4\) for the two coordinate projectors and variance \(1/2\). Small label count alone gives no saving. See coverage for a direct purity test.
- Approximate matching lifts (2026-12-26) · ARGUED, untested at larger errors. Compare the discarded Fourier tail with the negative margin of the separating functional before choosing the cell size.
