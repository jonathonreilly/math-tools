---
name: Path variance for differences across a joining
does: Transfers marginal spectral decay to an invariant coupling and bounds variance along a path by length times the actual discrepancy variance.
use_when: Two copies are strongly dependent and the discrepancy may be much smaller than either marginal.
kind: decay-and-gaps
field: Probability on trees
status: proved
checked: CHECKED by Codex by spectral projection, the two-lift matrix and its double root. No check of the infinite stochastic equation.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026/article.pdf §6, Path variance and the vertex and edge estimates
found: 2026-12-22
---

## Statement

**PROVED.** On the infinite \(d\)-regular tree, \(d\ge3,\ b=d-1\), take a uniform root sign, independent edge multipliers of mean \(0<\theta\le b^{-1/2}\) with values \(\pm1\), and propagate the signs by multiplication. Observe \(X_v(t)=t\sigma_v+B_v(t)\) for all \(t\ge0\), with independent standard Brownian motions independent of the spins. Let \((X,X')\) be **any** simultaneous automorphism-invariant coupling of this observation law with itself. For a measurable, square-integrable directed-edge assignment \(g\) of one array, equivariant almost surely for each fixed automorphism, set \(D_e=g_e(X)-g_e(X')\), \(S=E D_e^2\). On every deterministic simple path of length \(r\), in either consistent orientation,
\[
 E\left|\sum_{i=1}^r D_{e_i}\right|^2\le C_d r S .
\]
No spectral hypothesis on arbitrary functions of the pair is required.

## Why it works

**PROVED.** Use equivariant vertex and edge fields with norm the root or fixed-edge \(L^2\) norm. A centered radius-\(R\) vertex field \(f\) has covariance at distance \(k\) bounded in modulus by \(b^R\|f\|^2 b^{-k/2}\). For disjoint balls, condition on the two facing spins. Conditional means are multiples of those signs. The radial envelope \(b^{-k/2}\) is superharmonic with multiplier \(\rho=2\sqrt b/d<1\) for neighbor averaging \(A\). Averaging over walks gives \(\|A^nf\|^2\le b^R\|f\|^2\rho^{2n}\). Spectral projection and density remove the radius cost.

**CHECKED.** The difference map \(\delta\) has norm at most 2 and intertwines the averages. Thus \(\|A_{\rm pair}^n\delta f\|\le2\rho^n\|f-Ef\|\). The projection onto \(|\lambda|\ge\rho+\epsilon\) of each difference has norm at most \(2(\rho/(\rho+\epsilon))^n\|f-Ef\|\) for every \(n\). It vanishes on their closed span \(K\). This recovers the estimate in the **joined** norm even if \(\delta\) has no bounded inverse.

For tail and head lifts \(F,H\), \(F^*H=A_{\rm pair}\), so the squared norm of \(Fu+Hv\) on \(K^2\) lies between \(1\pm\rho\) times \(\|u\|^2+\|v\|^2\). The forward nonbacktracking average acts there by
\[
 \begin{pmatrix}0&-1/b\\1&d A_{\rm pair}/b\end{pmatrix}.
\]
On the orthogonal complement inside the edge-difference space it is minus reversal divided by \(b\), since the endpoint adjoints land in \(K\). The matrix scaled by \(\sqrt b\) has determinant one and fiber trace in \([-2,2]\). Cayley–Hamilton gives powers bounded by \(C_d(n+1)\) using \(|\sin(nu)/\sin u|\le n\), including the repeated-root limit. Transitivity identifies the lag-\(n\) covariance with the matrix coefficient of the unscaled power. Sum \(C_d(n+1)b^{-n/2} S\) over lags.

## Limits

Only the difference space inherits the estimate. Indeed a joining that sometimes copies and sometimes negates an entire symmetric sample can carry a nonconstant invariant bit. The argument for a fixed path needs transitivity on its continuations. Lattice translations alone do not give that.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open.** Try the spectral-projection step for the positive physical-time transfer on centered field words. Constants may depend on the word if long-time exponential rates agree. Test a slow mode orthogonal to all proposed words. If such a mode exists, the closed span misses it. The tree multiplier is unavailable on the four-dimensional lattice. See the finite-difference test in the coverage note.
- **Reconstruction on trees · ARGUED.** For other broadcast channels, test the two-ball covariance bound at the branching threshold first. A slower component defeats the stated proof.
