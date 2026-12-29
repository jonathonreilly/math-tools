---
name: Purity from conditional Hellinger losses and hidden-variable scores
does: Bounds a fourth-trace defect by residual score energy and identifies the exact cost of leaving specified variables uncontrolled.
use_when: A positive transfer kernel is a marginal over many hidden variables and raw derivatives cost the entire volume.
kind: decay-and-gaps
field: Probability, discrepancy and transfer operators
status: conditional
checked: CHECKED by Codex — derived the projection and path bounds by hand. Lean checks the cleared cell algebra, binary hidden fibres of all dimensions and budget arithmetic.
source: https://hexagonmath.org/2612.09639v1 §3, conditional centering of a path derivative. The transfer result is a separate application extending LIBRARY slice-affinity.md (2026-12-22).
found: 2026-12-28
---

## Statement

CHECKED by hand. Let $B(x,y)\ge0$ be a nonzero real Hilbert–Schmidt kernel on standard Borel probability spaces with base measures $dx,dy$. Use pointwise squares for densities and operator powers in traces. Write
$$w(x)=\int B(x,y)^2dy,\quad Z=\int w\,dx,\quad m(dx)=w(x)dx/Z,\quad p_x(y)=B(x,y)^2/w(x).$$
Ignore null rows. For independent $x,x'\sim m$ put $A=\int\sqrt{p_x p_{x'}}\,dy$. The starting identity from the library is
$$R=\frac{\operatorname{Tr}((BB^*)^2)}{Z^2}=E A^2.$$

**A variational bound.** Suppose each row $p_x$ is the observed marginal of a positive density proportional to $W_x(y,z)$, with $z$ a finite list of hidden coordinates under product reference probability $dz$. For this part take compact metric factors, continuous positive weights, and for each pair of rows a measurable choice of paths $W_t$ from $W_x$ to $W_{x'}$ continuously differentiable in the uniform norm and strictly positive throughout $0\le t\le1$. Let $P_t$ be the normalized joint law, $S=\partial_t\log W_t$, and $E_i$ the conditional average in hidden coordinate $i$ under $P_t$ with all other coordinates fixed. Choose any set $J$ of hidden coordinates, a scalar $a$, and functions $f_i$ of the whole configuration in $L^2(P_t)$, varying measurably with the pair and time. Define the cost for this pair by
$$C=\int_0^1 E_{P_t}\left(S-a-\sum_{i\in J}(f_i-E_i f_i)\right)^2 dt.$$
Then
$$1-R\le E\sin^2\!\left(\min\{\pi/2,\sqrt C/2\}\right)\le E\min\{1,C/4\}.$$
For $U=(Y,Z_{J^c})$, the minimum integrand over $a,f_i$ is precisely $\operatorname{Var}_{P_t}(E[S\mid U])$. Over paths as well, the minimum $C$ for each pair is $4\arccos^2 A_U$ where $A_U$ is the affinity of the two endpoint laws of $U$. Thus the best first bound with these allowed coordinates equals $E(1-A_U^2)$. It is exact for all hidden coordinates allowed. This compares **what remains visible**, even when the controls themselves are nonlocal.

## Why it works

CHECKED. Expanding the squared row inner product cancels both row normalizers. The remaining four factors integrate to the trace. Conditional centering of a joint derivative is the move from the confined-path argument in the paper. Here we apply it in reverse to remove unobserved variation.

**Projection.** With the pair and time fixed, every subtracted difference has zero mean given $U$. The squared norm splits into a conditional mean part and an orthogonal remainder. Take $a=E_{P_t}S$. To attain equality, set $H=W_t(S-E[S\mid U])$. For each $U$ its integral over the free coordinates $J$ vanishes. Under their product **reference** measure reveal these coordinates one by one. Write $H$ as the sum of the successive differences $H_i$ of its conditional averages, starting from zero. Each $H_i$ has zero integral in coordinate $i$ with the others fixed. Therefore $f_i=H_i/W_t$ has $E_i f_i=0$ under the **tilted** law. Their sum is the entire remainder. No uniform lower bound on the density across different systems enters the identity.

**Length.** The derivative of the log marginal density of $U$ equals $E[S\mid U]-ES$. The square root of that marginal travels on the unit sphere in $L^2$ at half the square root of the minimum integrand. Its angle between endpoints is at most the length, at most $\sqrt C/2$ by Cauchy–Schwarz. For example, differentiate the inner product with the initial point, projecting that point onto the tangent plane to obtain the angle bound. Integrating out coordinates increases affinity by Cauchy–Schwarz, so $A\ge A_U$. To attain minimum energy, write $\theta=\arccos A_U$. For endpoint marginal square roots $g_0,g_1$, take
$$g_t=\frac{\sin((1-t)\theta)g_0+\sin(t\theta)g_1}{\sin\theta}$$
or the constant path at zero angle. This positive unit vector has constant speed $\theta$. Multiply $g_t^2$ by the convex interpolation of the two conditional densities of the hidden coordinates given $U$ and by the interpolated endpoint normalizing constants. This produces the required weights. The minimizing path is useful for a converse and need not be physically realizable.

**Original prefix comparison retained.** For any finite product reveal of $Y$ let $A_j$ be the affinity after $j$ observations, $A_0=1$. With prefix densities $p,q$ at level $j-1$ and next conditional densities $p^s,q^s$, write $C_j=\int\sqrt{p(s)q(s)}(1-\int\sqrt{p^s q^s})ds$. Conditional factorization gives $C_j=A_{j-1}-A_j$, hence $E\sum C_j\le1-R=E\sum(A_{j-1}+A_j)C_j\le2E\sum C_j$. For two smooth positive conditional densities $b,c$ on a compact Lie group put $d\mu=(b+c)dy/2$ and $h=(b-c)/(b+c)$. The affinity loss is $\int(1-\sqrt{1-h^2})d\mu$, between $\frac12 E_\mu h^2$ and $E_\mu h^2$. If the mean-zero $h$ satisfies a Poincaré bound with constant $D$, the upper endpoint is at most $\frac D4 E_\mu[(1-h^2)^2|\nabla\log(b/c)|^2]$ by differentiation.

## Limits

A signed kernel can lose the cancellations in its trace when replaced by its magnitude. The projection needs the actual single-coordinate conditional law. Restricting the supports of the functions $f_i$ may cost more. Producing the exact minimizer via $H$ already requires a conditional response. Useful upper bounds need trial functions. The following tests show why using only a thin set of coordinates can fail.

CHECKED. On a binary chain with initial mean $b$ and transitions $(1+\rho uv)/2$ for signs $u,v$, $0<\rho<1$, the mean at site $j$ is $b\rho^{j-1}$. Compare initial means $\pm b$, $0<b<1$, with equal row probabilities and observe site $n$. The loss is $b^2\rho^{2(n-1)}/2$. If controls can change only sites $1,\dots,\ell<n$, the best first bound is $b^2\rho^{2\ell}/2$ since the remaining conditional future agrees given site $\ell+1$. Lean in work/Projection.lean checks integer cell identities, a decomposition into edge transfers for a binary fibre of arbitrary dimension, the cleared binary update and loss, and budget algebra. The integral and sphere arguments are by hand. No four-dimensional Wilson estimate is established.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open. For an even-side Wilson half slab use two copies of the hidden links with common cut data, so their integrated weight is $B(x,y)^2$. Use the unnormalized action derivative for $S$. Try controls at successive layers reaching toward the opposite cut, allowing dependence on both copies. Test first whether a retained layer has strongly separated marginal laws. Any visible $|g|\le1$ gives $1-A_U^2\ge(E_0g-E_1g)^2/4$ by Cauchy–Schwarz on the sum and difference of square roots. A failed budget rejects that choice of layers. A sufficient cost is $EC\le4/1501$ on each of the four rectangular doublings, since $-\log R\le (1-R)/R\le1/1500$ and the weights sum to 15. The uniform cost and a nonabelian gain remain open.

- Periodic SU(2) one-dimensional chain (2026-12-28) — CHECKED by hand. The first test fails for controls confined to a fixed width. On unit quaternions take the symmetric Markov kernel $P(x,y)=e^{\kappa x\cdot y}/c_\kappa$ against probability Haar measure, $\kappa>0$. Set $B=P^n$ in operator notation and take the paths of length $2n$ from $x$ back to $x$ with midpoint $Y$. The row marginal $m$ is Haar. If the position after $k\le n$ steps is retained, its density given $x$ is
$$P^k(x,v)P^{2n-k}(v,x)/P^{2n}(x,x).$$
Put $r=E_P[x\cdot V\mid x]$, independent of $x$. Its value lies in $(0,1)$ and tends to one by cap concentration. The retained position has mean $s x$ with $s\ge r^k$. Indeed the open walk mean is $r^k x$ by rotation invariance. Each transition power is increasing in the endpoint dot product. For the induction compare two endpoints and pair intermediate points by the reflection interchanging those endpoints. On the half closer to the preferred endpoint both kernel differences have the same sign. Weighting the open law by the return factor therefore increases the mean dot product by nonnegative covariance.

Use the bounded projection of $v$ along $x-x'$ to obtain $E(1-A_U^2)\ge r^{2k} E|x-x'|^2/4=r^{2k}/2$. Thus any fixed first uncontrolled distance fails as $\kappa$ grows. Meanwhile the true loss tends to zero for $n=\lceil e^{3\kappa}\rceil$. Indeed $P\ge e^{-2\kappa}$, so iterating its constant part gives $\|P^n-1\|_\infty\le(e^{2\kappa}+1)(1-e^{-2\kappa})^{n-1}$. This obstruction concerns the chosen controls. It also holds on the circle, and is no conclusion about four-dimensional Wilson dynamics.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Stops at the unregularized inverse: no bound for a general gradient of the fully coupled field. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
