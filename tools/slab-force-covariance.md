---
name: Transfer purity from opposite-face force covariances
does: Bounds a doubling cost by two restricted Poincaré inequalities and a weighted squared mixed Hessian of an open slab.
use_when: Single-face responses are extensive but forces at opposite faces act through a conditional interior law.
kind: decay-and-gaps
field: Transfer operators and lattice gauge theory
status: conditional
checked: CHECKED by the reader by hand, with rational mean and threshold algebra in Lean. Uniform interacting estimates open.
source: https://github.com/david44hello/paper_one_loop_mass_gap_2d_principal_chiral_models/blob/963aec77aed55fe6f1dec7e6d8babb24d2b82cf4/one_loop_mass_gap_2d_principal_chiral_models_v3.pdf §§2.3–2.4 pp. 8–11 and https://arxiv.org/pdf/2612.35953 Proposition 3.11 p. 10 for inspiration. New derivation here and in ../work/transfer.md §3
found: 2026-12-26
---

## Statement

CHECKED by hand, conditional synthesis. Neither paper states this test. Let $K(x,y)>0$ be $C^2$ on two compact connected Riemannian manifolds without boundary with probability volumes $dx,dy$. Write $Z=\int K^2$, $d\pi=K^2dx\,dy/Z$, $d\mu=m(x)dx$ for its first marginal, $\nu_x$ for the conditional second law and $\psi_x(y)=K(x,y)/\sqrt{Zm(x)}$. Let $A_x,B_{xy}$ be measurable positive semidefinite forms acting on cotangent vectors with finite integrals below. Suppose
\[
 \operatorname{Var}_\mu f\le E_\mu |d_x f|_{A_x}^2,\qquad
 \operatorname{Var}_{\nu_x}g\le E_{\nu_x}|d_y g|_{B_{xy}}^2 .
\]
The first is needed only on $f(x)=\psi_x(y)$ for fixed $y$. The second is needed for almost every $x$ only on components of $g(y)=d_x\log K(x,y)$ in fixed directions at $x$, including their linear combinations. Set
\[
 b=E_\pi\|A_x^{1/2}(d_xd_y\log K)B_{xy}^{1/2}\|_{\rm HS}^2,\qquad
 P=\operatorname{Tr}[(K^*K)^2]/Z^2.
\]
If $b<1$ then $P\ge(1-b)^2$ and $-\log P\le2b/(1-b)$.

## Why it works

CHECKED. Put $U=\int\operatorname{Var}_\mu(\psi_x(y))\,dy$. Independent $x,x'$ have mean row affinity $E\langle\psi_x,\psi_{x'}\rangle=1-U$. Its second moment is $P$ by multiplying out the four kernel factors. The row derivative is
\[
 d_x\psi_x(y)=\psi_x(y)\big[d_x\log K(x,y)-E_{\nu_x}d_x\log K\big].
\]
The first inequality bounds $U$ by the mean conditional variance in the $A_x$ metric. At fixed $x$ apply the second to each component after multiplying by $A_x^{1/2}$. This gives $U\le b$. Use the square of the mean and $-\log(1-b)\le b/(1-b)$.

For $K=\int e^{-H(x,y,z)}dz$ with a finite fixed reference and differentiable dominated integrand through second order, the mixed Hessian is
\[
 \operatorname{Cov}_{z\mid x,y}(d_x H,d_y H)-E_{z\mid x,y}d_xd_yH .
\]
Keep the contact term unless there is no direct interaction. The expectation defining $b$ is under the **squared** kernel. The covariance inside it is in **one** slab. [The worked test](../work/2026-12-23/b00/transfer.md) includes a midpoint factorization and a Gaussian control.

## Limits

Constants on all functions can be useless. Degenerate directions may be removed only if the two indicated families still satisfy the inequalities. A uniform entrywise estimate can lose the square of the number of boundary links. [Lean](../work/2026-12-23/b00/Slab.lean) checks rational mean inequalities, a two-sided estimate and the threshold arithmetic with these axioms. It does not prove the differential estimates or the real-integral identities.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open. For the four even-period doublings it suffices to have $b\le1/3001$ on each, since the log costs have weights $8,4,2,1$. Test the slow transverse mode first. CHECKED a free massless lattice oscillator already violates the allowed first cost. The [ordered adjoint method](ordered-ward-pair.md) can remove local force variance inside a collar, but such subtractions alone leave the cross covariance unchanged. A Wilson-specific estimate is needed.
- Finite-size effects in reflection-positive spin systems (2026-12-26) — ARGUED, untested. First check the two inequalities on the indicated responses alone, including nearly degenerate orientations.
