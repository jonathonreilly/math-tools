---
name: Two-sided spectral repair by correlated edge switches
does: Push both nearly extremal spectral bands strictly inside the tree interval without changing graph size or degree.
use_when: An almost optimal regular graph has local projector bounds and most bulk Green blocks look like those of a tree.
kind: construction
field: Spectral graph theory
status: proved
checked: CHECKED by Codex for the ideal inverse, marginal preservation, mean shift and dominant error exponents.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Deterministic-nonbipartite-Ramanujan-graphs-in-every-fixed-degree-September-23-2026/paper.pdf §8, exact repair by simultaneous switches, steps 1–7
found: 2026-12-26
---

## Statement

**PROVED.** Fix integer \(d\ge3,\ C_0\ge1\). For a simple \(d\)-regular graph on sufficiently many \(n\) vertices, let \((v_i,\lambda_i)\) be an orthonormal adjacency eigensystem on the orthogonal complement of constants. Set \(s=2\sqrt{d-1},\ a=10^{-4},\ e=n^{-2/3+a},\ W=n^{-2/3+100a},\ x_i^\sigma=s-\sigma\lambda_i\) for both signs. Require

1. \(x_i^\sigma>-e/20\) for all \(i,\sigma\).
2. \(\sum_{x_i^\sigma\le w}|v_i(p)|^2\le C_0w^{3/2}\) at every vertex and sign, \(2e\le w\le2d\).
3. For every pair of cutoffs \(w_\sigma\in[W,2W]\) avoiding the corresponding slacks, put \(R_\sigma=\sum_{x_i^\sigma\ge w_\sigma} v_i v_i^T/x_i^\sigma\). Except on a fraction \(C_0n^{-0.1}\) or less of oriented edges, both endpoint blocks of these two matrices differ entrywise by at most \(n^{-0.024}\) from their respective
\[
 P_\sigma=(d-2)^{-1}\begin{pmatrix}\sqrt{d-1}&\sigma\\\sigma&\sqrt{d-1}\end{pmatrix}.
\]

A deterministic polynomial-bit algorithm finds \(M=\lceil n^{1/3+10a}\rceil\) vertex-disjoint switches \(uv,xy\mapsto uy,xv\) giving a simple regular graph with all nonconstant eigenvalues strictly in \((-s,s)\).

## Why it works

Write \(F\) for the two-coordinate swap and \(U=[e_u-e_x,e_v-e_y]\). Each signed precision changes by \(U\sigma F U^T\). After eliminating the positive bulk the ideal near correction uses \(K_\sigma=(\sigma F+2P_\sigma)^{-1}=(d-2)^{-1}\left(\begin{smallmatrix}-s&\sigma d\\\sigma d&-s\end{smallmatrix}\right)\). Its indefinite sign matters. The ideal block has determinant \(-1\), so stability of inertia preserves the positive bulk even if the original near slacks are negative.

For uniform independent oriented edges \(g,j\) let \(z_i(g)\) be the column of endpoint values, \(M_i=\left(\begin{smallmatrix}1&\lambda_i/d\\\lambda_i/d&1\end{smallmatrix}\right)\). Tilt their joint density to
\[
 1-\frac{2n}{BJ}\sum_{\tau=\pm1}\sum_{x_i^\tau<t_\tau} z_i(g)^TK_\tau z_i(j)
\]
with \(2e\le t_\tau\le3e\) off the slacks, \(J=n^{1.6a}\), \(B\) large fixed. Local mass bounds the perturbation by \(O(ne^{3/2}/J)=o(1)\).

**CHECKED.** Each marginal is unchanged since each endpoint column has mean zero. Its covariance against mode \(k\) is \(\delta_{ik}M_i/n\). Expanding the difference of the two columns gives uniform drift \(-4x_i^\sigma/((d-2)n)\), which only rescales the slack. The two mixed terms against the tilt give the extra \(4\operatorname{tr}(K_\sigma M_iK_\sigma M_i)/(BJn)>0\) on targeted near modes. This trace is a squared Frobenius norm. Opposite targets are disjoint there. Over \(M\) draws the gain has order \(n^{-2/3+8.4a}\), exceeding \(e\).

## Limits

The tilt precedes dropping atypical edges and invalid draws. The paper controls the compressed fluctuation on scale \(\sqrt M W^{3/2}\) and the bulk cross-block error on scale \(M/(\sqrt n W^{1/4})=O(n^{-15a})=o(en/M)\). Pairwise-independent affine draws allow enumeration followed by exact positivity tests on \(4(d-1)I-A'^2\) off constants. I did not verify all reference estimates, cutoff algorithms or finite-precision margins.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), failed as direct repair.** Changing a Wilson interaction to move eigenvalues loses the specified partition function. A measure-preserving relabeling alone is isospectral. Neither operation realizes this repair.
- **ARGUED — large-girth extremal graphs, untested.** First count switches making short cycles. Enforcing absence of such cycles can remove too much of the tilted law.
