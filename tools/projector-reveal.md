---
name: Purity from randomly revealed row projectors
does: Decompose a normalized fourth trace defect into single-observation prediction gains and locate contributions hidden until a circuit or a relative frame is observed.
use_when: A transfer kernel has correlated boundary coordinates, and a product approximation to their law introduces an uncontrolled loss.
kind: decay-and-gaps
field: Probability and gauge-invariant transfer operators
status: conditional
checked: CHECKED by Codex — derived the projection identity, graph criteria and positive SU(2) example by hand. Lean checks finite algebra only. No uniform Wilson estimate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026.pdf §6.1 for partial revelation only. The transfer result and example are new derivations here, not assertions of that paper. See also coverage.md and work/Variance.lean.
found: 2026-12-26
---

## Statement

**CHECKED — conditional synthesis.** Let \(K(x,y)\) be a nonzero real Hilbert–Schmidt kernel on two standard probability spaces with reference measures \(dx,dy\). Suppose \(x\) has finitely many observable coordinates indexed by \(E\) generating its sigma field. Put \(Z=\int K^2\,dx\,dy\), and sample \(X\) from
\[
 d\mu(x)=\|K(x,\cdot)\|_2^2\,dx/Z.
\]
Ignore null rows. Let \(u_x=K(x,\cdot)/\|K(x,\cdot)\|_2,\ P_x=u_x\otimes u_x\) be the rank-one projector. Set \(M_F=E_\mu[P_X\mid X_F]\) for each \(F\subset E\). For each \(e\), include every **other** coordinate in \(F\) independently with probability \(t\). Then
\[
 \theta=1-\frac{\operatorname{Tr}((K^*K)^2)}{Z^2}
 =\int_0^1 I(t)\,dt,\quad
 I(t)=\sum_{e\in E} E_F E_\mu\|M_{F\cup\{e\}}-M_F\|_{HS}^2.
\]
Only the mask bits are independent. One may instead sum along any fixed reveal order. On a product kernel, extra independent rank-one factors contribute zero and leave the original profile unchanged.

## Why it works

**CHECKED.** \(M_\varnothing=K^*K/Z\) and \(\|P_x\|_{HS}^2=1\). With \(g(F)=E_\mu\|M_F\|_{HS}^2\) the charge equals \(g(F+e)-g(F)\) by orthogonal projection. Differentiate the multilinear Bernoulli average of \(g\) in each mask parameter before setting all to \(t\). Integration gives \(g(E)-g(\varnothing)\). Equivalently, assign independent uniform arrival times and condition on the time of \(e\). A normalized auxiliary rank-one row projector is constant, so tensoring by one preserves every active norm.

For computation, take \(A_F=E_{dx}[K(x,\cdot)\otimes K(x,\cdot)\mid x_F]\). Then \(M_F=A_F/\operatorname{Tr} A_F\) on the support by change of measure. To upper bound a charge, replace \(M_F\) **in the difference** by any square-integrable predictor using just \(X_F\). The minimum is attained at \(M_F\). For a lower bound, take any centered contrast \(b(X_{F+e})\) with \(E_\mu[b\mid X_F]=0\), \(0<E_\mu b^2<\infty\). The charge is at least \(\|E_\mu[bP_X]\|_{HS}^2/E_\mu b^2\) by Cauchy–Schwarz. Every \(g(F)-g(\varnothing)\) lower bounds the full defect.

**CHECKED — gauge test.** Suppose \(x\) consists of compact group links on a finite graph under product Haar and the row is invariant under vertex gauge changes of \(x\) alone. Then \(M_F\) is invariant under all vertex actions on the revealed graph, by changing the integrated variables. It is constant on a forest. A new edge joining two components costs zero if one component is a tree. A gauge rotation can be transported down that tree while fixing all its links, changing the new edge arbitrarily. For abelian groups the same holds for any two components. For SU(2) with cycles on both sides a relative conjugation can become visible. In all cases adding only tree branches to a revealed subgraph is free.

## Limits

**CHECKED counterexample.** On two disjoint squares connected by a path of \(\ell\ge1\) edges take independent SU(2) Haar links as reference. Let \(A,B\) be the loop holonomies based at the endpoints and \(g\) the path holonomy. With \(\tau=\tfrac12\operatorname{Re}\operatorname{tr}\), set
\[
 h(x)=\tau(AgBg^{-1})-\tau(A)\tau(B),\qquad
 K(x,y)=1+\tfrac12 h(x)h(y).
\]
This gauge-invariant kernel is symmetric, pointwise at least \(1/2\) and positive semidefinite. Indeed \(h\) is minus the dot product of the imaginary quaternion parts after rotating one by \(g\), so \(|h|\le1\). Under Haar the imaginary parts have covariance \(I_3/4\) by spherical symmetry. Thus \(v=E_{dx}h^2=3/16\). Integrating any one edge kills \(h\), by sign on a square or by conjugation averaging on the path.

In the orthonormal basis \(1,h/\sqrt v\), the two off-diagonal entries of \(P_x\) equal \((\sqrt v/2)h/(1+vh^2/4)\). The sampling density is \((1+vh^2/4)/Z,\ Z=1+v^2/4\). Hence both conditional entries vanish on **every proper subset**, by cancellation with this density. Their joint energy at full revelation is
\[
 C=\frac{v}{2Z}\int\frac{h^2}{1+vh^2/4}\,dx
 \ge\frac{v^2}{2Z(1+v/4)}=\frac{1152}{1033\cdot67}>\frac1{100}.
\]
Writing \(m=\ell+8\), these entries alone give \(Cmt^{m-1}\) in \(I(t)\). A path edge is last with probability \(\ell/m\), and is then a bridge between two cyclic components. No single integrable majorant in \(t\) works over this family, by dominated convergence on this contribution. An order exposing a spanning tree first moves the charge to a closing edge. It cannot erase the charge. The kernel is a diagnostic example, with no claim that it is a Wilson slab.

## Tried on

- **CHECKED — Wilson SU(2) (2026-12-26), reduction only.** Use \(K=T^{D/2}\) on an even rectangular period with a gauge-projected symmetric one-step transfer. Then \(\theta=1-\operatorname{Tr}(T^{2D})/\operatorname{Tr}(T^D)^2\). A cost at most \(1/1501\) on each of the four rectangles suffices for the requested pressure bound. First test a winding contrast or two separated loops with a connecting path. The graph criteria are exact, the uniform integrated estimate is open. See [coverage](../coverage.md) for the center test.
- **ARGUED — Quantitative mixing of lattice gauge fields (2026-12-26), untested.** Try an order growing connected regions. Fault test any truncation that forgets long paths using the two-square example. A rank-one spectator should have no effect.

The [finite checks](../work/Variance.lean) cover the scalar conditional projection identity, a Bernoulli difference, the two-sector algebra and the last rational comparison. [Checks.lean](../work/Checks.lean) verifies the discrete row-minor identity. The probability and group arguments are by hand.
