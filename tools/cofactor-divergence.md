---
name: Polarize a Hessian cofactor on rank-one symbols
does: Prove a divergence identity through singular and indefinite quaternionic Hessians by testing a polynomial on exponentials.
use_when: The inverse formula breaks down along an interpolation and the desired differential identity has constant coefficients after polarization.
kind: algebraic
field: Nonlinear PDE
status: proved
checked: CHECKED by Codex, image argument, polynomial extension and the two by two case
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Local-smoothing-for-the-Euclidean-wave-equation-October-25-2026/paper.pdf §§3.1–3.3, especially Cofactor divergence
found: 2026-12-22
---

## Statement

**PROVED** For $m\ge1$, $k=3$ or $4$, take the first $k$ units of $(1,\mathbf i,\mathbf j,\mathbf k)$ as $e_\alpha$. On an open subset of $\mathbb R^{mk}$ set, for smooth real $u$,
$$
 G_a(u)=\sum_\alpha e_\alpha\partial_{a\alpha}u,\qquad
 H_{ab}(u)=\sum_{\alpha,\beta}e_\alpha\bar e_\beta\partial_{a\alpha}\partial_{b\beta}u .
$$
For Hermitian quaternionic $M,N$, let $M:N=\Re\operatorname{tr}(MN)$ and $C(M):N=\left.\partial_t\det(M+tN)\right|_0$, using the Moore determinant (product of real eigenvalues). Then
$$
 \sum_{a,\alpha}\bar e_\alpha\partial_{a\alpha}C(H(u))_{ab}=0\quad\text{for every }b.
$$
In particular $A=C(H(u))$ satisfies $A:H(v)=\operatorname{div}(A^\mathbb R\nabla v)$, where $A^\mathbb R_{a\alpha,b\beta}=\Re(\bar e_\alpha A_{ab}e_\beta)$.

## Why it works

**PROVED** For $m>1$ polarize the homogeneous degree $m-1$ cofactor by taking the coefficient $Q$ of $\prod_{j=1}^{m-1}t_j$ at $\sum t_jg_jg_j^*$. For positive weights the sum is singular with image the span of the $g_j$. The adjugate identity makes the cofactor vanish on that image. Coefficient extraction preserves these zeros. On real exponentials $u_j=e^{\xi_j\cdot z}$ the Hessian symbol is $g_jg_j^*$ with $(g_j)_a=\sum_\alpha e_\alpha(\xi_j)_{a\alpha}$. Row differentiation gives $(\sum g_j)^*Q=0$. Vanishing for every set of real covectors kills every coefficient of the polarized differential operator. Equal inputs give $(m-1)!$ times the desired identity. At $m=1$ the cofactor is constant.

**CHECKED** The image assertion follows by taking the kernel of the positive quadratic form, even with dependent columns. At $m=2$, column one is $(H_{22},-H_{21})^t$. The second term in its divergence uses $\bar e_\alpha e_\beta$ contracted against symmetric second derivatives in block two. Symmetrization yields $\delta_{\alpha\beta}$, exactly canceling the first term.

## Limits

**CITED** The paper credits Alesker for real column conservation in the positive setting. **ARGUED** The extension to a singular endpoint and three real coordinates per index is the reason to retain this proof. Noncommuting derivatives or variable frames introduce lower-order terms. I checked the polynomial implication assuming the Moore determinant identities, without reconstructing its spectral theory.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), open only as a diagnostic. Polarize a proposed local cancellation on the Lie algebra and then compute its first commutator term. If the residual has indefinite sign already on two nonparallel color components, a positive current needs another correction. No lattice estimate is obtained.
