---
name: Weyl-weighted variance from the trace-free Hessian
does: Strengthen the scalar Poincaré weight by both squared Weyl norms without differentiating eigenframes.
use_when: Bochner leaves a positive Hessian square and a divergence-free skew tensor can turn part of it into a gradient term.
kind: decay-and-gaps
field: Einstein geometry
status: proved
checked: Codex checked the contraction using trace-free spectra and the factor 4/3 in Bochner. No polynomial certificates are needed for this lemma.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Zero-Plane-Rigidity-for-Einstein-Four-Manifolds-October-4-2026/einstein-boundary.pdf §§2–3, weighted variance and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positively-curved-Einstein-four-manifolds-September-23-2026/paper.pdf §3, equation (4)
found: 2026-12-22
---

## Statement

**PROVED.** On a connected oriented smooth closed Riemannian four-manifold with $\mathrm{Ric}=3g$ and nonnegative sectional curvature, write the curvature operator on self-dual and anti-self-dual two-forms as $I+T,I+U$. With Hilbert–Schmidt norms and expectation for normalized volume, every real $a\in H^1$ satisfies
\[
 \operatorname{Var}(a)\le\mathbb E\frac{|\nabla a|^2}{4+(\|T\|^2+\|U\|^2)/6}.
\]
The October proof includes the non-strict curvature boundary.

## Why it works

**PROVED.** Set $S=\mathrm{Hess}_0\phi$. The integrated Bochner formula reads $\mathbb E(\Delta\phi)^2=4\mathbb E|\nabla\phi|^2+\tfrac43\mathbb E|S|^2$. View the Weyl tensor $W_{ikjl}$ as an operator with row $ij$, column $kl$. On trace-free symmetric tensors its eigenvalues are $t_i+u_j$ for the two block spectra. They are at most four since $-\min t-\min u\le2$ by sectional curvature and each triple sums to zero.

**CHECKED.** Remove the trace, integrate by parts using $\nabla_kW_{ikjl}=0$, and commute the skew pair $i,k$. This replaces $\mathbb E\langle WS,S\rangle$ by the gradient contraction with $\tfrac12\sum_{ikj} W_{ikjl}R_{ikja}$. In orthogonal complex structure frames $I_s,J_s$ of squared norm four, each curvature block expands as $\frac12\sum(1+t_s)I_s\otimes I_s$ or its opposite. Orthogonality kills mixed terms and $I_s^t I_s=I$. The contraction equals $\frac12\sum_s(t_s^2+u_s^2)g_{la}$. Spending the Hessian term at the rate $(4/3)/4$ gives precisely the displayed gain. Solve $\Delta\phi=a-\mathbb E a$ and use weighted Cauchy–Schwarz, then density.

## Limits

**ARGUED.** An ambient curvature bound alone misses the divergence-free cancellation. A weighted measure adds a drift term in integration by parts. The inequality is local in its weight, so its uniform constant need not improve at zeros.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth testing.** On the product of link groups with Wilson measure $e^{-S}dg$, seek a skew tensor $A$ with $\nabla_k A_{ikjl}-S_k A_{ikjl}=0$ and bounded action on horizontal Hessians. First insert a single plaquette into this identity. Any uncancelled term of order $\beta$ must be paid for. The product dimension is not four and a configuration-space variance bound alone does not give a transfer gap. A commutator gain should vanish on the abelian control.
