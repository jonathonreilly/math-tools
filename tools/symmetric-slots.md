---
name: Averaging one action over interchangeable tensor slots
does: Replace a one-slot energy by a geometric trace with a controlled error and use near equality to force commutation.
use_when: Symmetric tensors of high, possibly varying degrees share the same one-slot space.
kind: bound
field: Matrix analysis and probability
status: proved
checked: CHECKED by Codex, independent order-contraction proof, sharp finite improvement and tangent examples, Lean checked the slot sum and deficit algebra in work/Slots.lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf §6.1, averaging over symmetric slots and saturation of the square-root energy
found: 2026-12-22
---

## Statement

**PROVED** Let $V$ be a finite-dimensional real or complex Hilbert space, $\Psi=\bigoplus_j\psi_j$ a finite sum with $\psi_j\in\operatorname{Sym}^{n_j}V$, $n_j\ge k\ge2$. No normalization is required. Define the one-slot reduction by $\operatorname{tr}(\rho X)=\sum_j\langle\psi_j,X_{(1)}\psi_j\rangle$, where $X_{(i)}$ acts on slot $i$. For self-adjoint $H$, on each component let $H_{\rm av}=n_j^{-1}\sum_i H_{(i)}$. Put $R=\sqrt\rho$, $a=\operatorname{tr}(\rho H^2)$, $g=\operatorname{tr}(RHRH)$. The manuscript gives $\|H_{\rm av}\Psi\|^2\le g+2a/k$.

**CHECKED** Keeping the sign of the diagonal correction gives the sharper bound
$$
 \|H_{\rm av}\Psi\|^2 \le (1-1/k)g+a/k
 =a-\tfrac12(1-1/k)\|[H,R]\|_F^2 .
$$
For a differentiable real-parameter curve of such tensors, at a point where $R$ is differentiable let $\dot R=(HR+RH)/2$ with $H$ self-adjoint, zero on the kernel-to-kernel block. Write $e=\|\dot R\|_F^2$, $d=\|\dot\Psi\|^2$, $c=\|[H,R]\|_F^2$. Then
$$
 e^2\le d\big(e-(1-2/k)c/4\big),\qquad e\le d,\qquad
 (1-2/k)c\le4(d-e).
$$

## Why it works

**PROVED** For each component take $a_j=\langle H_{(1)}^2\rangle_j$, $b_j=\langle H_{(1)}H_{(2)}\rangle_j$ in its unnormalized vector state. The expansion is $\sum_j[b_j+(a_j-b_j)/n_j]$. The paper uses weighted Schatten interpolation to show $|\sum b_j|\le g$.

**CHECKED** Here is a different proof. On Hermitian matrices define $C$ by $\operatorname{tr}(XC(Y))=\sum_j\langle X_{(1)}Y_{(2)}\rangle_j$. Commuting positive factors give positivity, exchanging slots gives self-adjointness for the real trace inner product, and $C(I)=\rho$. Restrict to the support of $\rho$ for the two-slot term. All slots lie in that support because a kernel projection has zero squared norm on each component. With $D=\rho^{-1/4}$ there, the map $L(Y)=D C(DYD)D$ is positive and self-adjoint and fixes $R$. The order interval $[-R,R]$ is invariant and absorbing. Iterating on each Hermitian eigenvector shows that every eigenvalue lies in $[-1,1]$. Test on $Y=\rho^{1/4}H\rho^{1/4}$ to get $|\sum b_j|\le\|Y\|_F^2=g$. Keep the original uncompressed $a_j$.

By symmetry $a_j-b_j=\|(H_{(1)}-H_{(2)})\psi_j\|^2/2\ge0$. Replace $1/n_j$ by $1/k$ **before** bounding the sum of correlations. For the derivative, in an eigenbasis use $H_{ij}=2\dot R_{ij}/(r_i+r_j)$ when the denominator is positive. Positivity of the curve kills the remaining block at interior differentiability points. Direct expansion gives $a=e+c/4$, $g=e-c/4$. Pair $\dot\rho$ with $H/2$ to get $e=\Re\langle\dot\Psi,H_{\rm av}\Psi\rangle$. Cauchy gives the first inequality. For $d>0$ it gives $(1-2/k)c/4\le e(d-e)/d\le d-e$. At $d=0$ both $e$ and $c$ vanish.

## Limits

**CHECKED** With $\Psi=u^{\otimes k}$ for a unit vector and $H$ interchanging $u$ and an orthogonal unit vector, $g=0$, $a=1$, and the $k$ modified tensors are orthogonal. The coefficient $1/k$ is necessary. For a real unit-speed rotation of $u$, $d=k$, $e=2$, $c=8$, giving equality in the first derivative inequality. At $k=2$ there is no commutator control. Interchangeability is essential. I did not verify all of the source's limiting tensor hierarchy.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), open for symmetric replica amplitudes. First compute $d-e$ for a common link perturbation. Near equality would suppress off-diagonal response of the reduced square root. Independent copies of one rotating row already cost $d=k$ for $e=2$, so merely taking many replicas fails. An interacting estimate would have to explain saturation and distinguish the abelian comparison.
- **ARGUED** Quantitative stability for Gaussian functional inequalities (2026-12-22), test whether a finite near-extremizer supplies $k>2$ and a small derivative deficit before any limiting representation.
