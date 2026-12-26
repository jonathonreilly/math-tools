---
name: Packing almost orthogonal rank-one tensors
does: Bounds how many product vectors can have large projection onto any d-dimensional space, independently of ambient dimension.
use_when: Each factor has small pairwise correlations except for a sparse set of neighbours and a rank bound alone loses too much.
kind: bound
field: Geometric functional analysis and ergodic theory
status: proved
checked: Codex by hand, cluster size, covariance compression, Gaussian moment recursion and rank window
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-convergence-of-fourfold-ergodic-averages-for-mixing-transformations-October-4-2026/fourfold-ergodic-averages.pdf §4, Theorem 4.1 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pointwise-Multiple-Ergodic-Averages-for-Mixing-Transformations-October-4-2026/multiple-ergodic-averages.pdf Appendix A, tensor packing theorem
found: 2026-12-22
---

## Statement

**PROVED.** Let \(x_j,y_j\) for \(1\le j\le m\) be unit-ball vectors in two real Hilbert spaces. For each family independently, each index has at most \(L\) other indices with absolute inner product greater than \(\eta\). Assume \(d\ge1,L\ge0\) integers, \(0<\epsilon\le1\), \(0\le\eta\le\epsilon^2/10^4\). For every orthogonal projection \(P\) of rank at most \(d\) in the Hilbert tensor product,
\[
 \#\{j:\|P(x_j\otimes y_j)\|\ge\epsilon\}
 \le C(1+L)\epsilon^{-2}
 \exp\!\big(C\epsilon^{-2}\sqrt d\log(2+d)\big)
\]
with universal \(C\). In particular the fraction tends to zero for fixed \(\epsilon,L\) if \(\sqrt d\log(2+d)=o(\log m)\). This includes \(d=\lceil(1+\log m)^{3/2}\rceil\).

## Why it works

**PROVED.** Project the testing space onto the tensor product of the finite spans. Testing can only improve. Take Hilbert–Schmidt orthonormal matrices \(A_a\) spanning that space. Remove the eigenspaces above \(\sqrt d\) of \(\sum A_aA_a^*\) on the left and \(\sum A_a^*A_a\) on the right. Both traces are at most \(d\), so each removed space has dimension at most \(\sqrt d\).

**CHECKED.** Any \(s\)-term average of one family has squared norm at most \((1+L)/s+\eta\) by ordered pair counting. Cover each removed unit ball at radius \(\epsilon/40\). In a cell containing projections of size \(>\epsilon/10\), those projections average to norm at least \(\epsilon/20\). Thus deleting all such indices costs at most \(C(1+L)\epsilon^{-2}(1+80/\epsilon)^{\sqrt d}\).

Compress the matrices to the two remaining spaces, obtaining \(B_a\). Each surviving hit has \(v_j=(\langle x_j,B_a y_j\rangle)_a\) of norm at least \(\epsilon/2\), since trimming costs at most \(\epsilon/5\). The map to these vectors is contractive. A maximal \(\epsilon/8\)-separated subset of hits of size \(l\) covers them. Each cluster has at most \(C(1+L)\epsilon^{-2}\) members by the average bound for tensors with \(2L,\eta^2\).

**PROVED.** With independent standard normals \(g_a\), compare \(\langle g,v_j\rangle\) to independent normals of variance \(\epsilon^2/128\) by Gaussian increment comparison. For \(l\ge2\),
\[
 c\epsilon\sqrt{\log l}\le\mathbb E\|\textstyle\sum g_aB_a\|_{\rm op}
 \le C d^{1/4}\sqrt{\log(2+d)}.
\]
**CHECKED.** In the symmetric dilation \(H_a=\left(\begin{smallmatrix}0&B_a\\ B_a^*&0\end{smallmatrix}\right)\), \(S=\sum H_a^2\) has norm \(\le\sqrt d\), trace \(\le2d\). For \(H=\sum g_a H_a\), Gaussian integration by parts gives \(2q-1\) differentiated positions. In an eigenbasis of \(H\), weighted AM–GM and symmetry of \(|(H_a)_{ij}|^2\) bound each summed trace by \(\|S\|\operatorname{tr}|H|^{2q-2}\). Iterate from \(\mathbb E\operatorname{tr}H^2=\operatorname{tr}S\) and take \(q\asymp\log(2+d)\). Squaring the comparison gives the exponent.

## Limits

**CHECKED.** A net on the whole testing ball would put \(d\) in the exponent. The improvement uses separation in both factors. Constants are unspecified. The theorem controls the fraction of a given family seen by a subspace, with no upper bound on the dimension of an unknown spectral subspace. I did not optimize the logarithm.

## Tried on

- **ARGUED • Yang–Mills (2026-12-22, open as a diagnostic).** In a doubled transfer space test products of two families of centred block probes against the low-energy subspace. Reject an application if the Gram graphs get dense at fixed \(\eta\) under mesh refinement, or if the test space exceeds the rank window. Even a pass leaves states orthogonal to the probes. An independent completeness or amplification estimate would be essential.
- **ARGUED • Furstenberg's pointwise multiple averages problem (2026-12-22, open in the general setting).** Try this on the relatively mixing part after conditioning on structure. Uniform control of the exceptional graphs on fibres is the first test.
