---
name: Two endpoint moments in a block log determinant
does: Bound an averaged determinant below using a nonnegative scalar kernel and second moments of correlated matrix blocks.
use_when: A closed-walk expansion contains noncommuting local factors and no independence is available.
kind: bound
field: Riemannian geometry
status: proved
checked: Codex rederived the finite matrix statement, linear correction and continuum constant. The volume quadrature was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positively-curved-Einstein-four-manifolds-September-23-2026/paper.pdf §8, lower radial comparison, with §4 discrete Jacobi determinant
found: 2026-12-22
---

## Statement

**PROVED** for Jacobi matrices. **CHECKED** in the following finite generality. Let $G$ be a real symmetric positive semidefinite $n\times n$ matrix with nonnegative entries. Let $R_i$ be jointly distributed symmetric $d\times d$ matrices with $0\preceq R_i\preceq LI$, $L>0$, $\mathbb E\operatorname{tr}R_i^2\le m_2$, and $L\|G\|<1$. Put $H=(G^{1/2}\otimes I)\operatorname{diag}(R_i)(G^{1/2}\otimes I)$, $\alpha=m_2/L^2$, $b=\sum_i G_{ii}\mathbb E\operatorname{tr}R_i$. Then
\[
 \log\mathbb E\det(I-H)\ \ge\ \mathbb E\log\det(I-H)
 \ \ge\ \alpha\log\det(I-LG)+\alpha L\operatorname{tr}G-b .
\]
In the paper, take a closed connected oriented Einstein four-manifold with $\mathrm{Ric}=3g$, positive sectional curvature and volume average $(|W^+|^2+|W^-|^2)/6=3$ in curvature-operator norms. Along a random unit geodesic with invariant probability, solve $J''+\mathcal R J=0$, $J(0)=0,J'(0)=I$ in the parallel normal frame, with $\mathcal R$ the radial curvature. For $\theta=\sqrt3 t\in(0,\pi)$,
\[
 \mathbb E\det J(t)\ge t^3(\sin\theta/\theta)^{5/6}e^{-\theta^2/36}.
\]

## Why it works

**CHECKED.** Each length $k\ge2$ closed walk has scalar weight $\prod G_{i_j i_{j+1}}\ge0$. Bound the absolute trace of its block product by $L^{k-2}\|R_{i_1}\|_{HS}\|R_{i_k}\|_{HS}$. Cauchy–Schwarz in probability bounds its expectation by $\alpha L^k$, even for repeated indices. Summing gives $\mathbb E\operatorname{tr}H^k\le\alpha L^k\operatorname{tr}G^k$. Expand the logarithm, keeping $k=1$ exact, and apply Jensen.

**PROVED.** With mesh $a=t/N$ take $G=a^2\operatorname{tridiag}(-1,2,-1)^{-1}$ on $N-1$ interior nodes. The second-difference recurrence identifies $\det(I-H)$ in the limit with $\det J(t)/t^3$. Here $L=3$, $m_2=15/2$, $b=3\operatorname{tr}G$, $\operatorname{tr}G\to t^2/6$. Thus $\alpha=5/6$ and the correction is $-t^2/12$. The scalar determinant tends to $\sin\theta/\theta$.

## Limits

**CHECKED.** Constant blocks $R_i=LI$ attain equality for $m_2=dL^2$. Positive semidefiniteness alone does not ensure nonnegative walk weights. A comparison of extensive log determinants from opposite sides can lose the entire finite-size effect.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth testing only after bulk cancellation.** In an exact Gaussian integration over a shell, pair the contractible walks of the two periods before using the estimate on the remainder. Test the absolute walk sum restricted to odd winding first. The test fails if the scalar comparison reaches spectral radius one without a summable winding tail, or if the two volumes use different local block laws. No determinant representation of the interacting integral is established here.
