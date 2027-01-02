---
name: Smooth Kirchhoff currents at separated resistance scales
does: Control a constrained quadratic minimizer through arbitrarily unequal large resistances with a smooth first-order perturbation.
use_when: A network degenerates at several independent rates and inversion of its cycle matrix looks singular.
kind: multiscale
field: Geometric analysis and quantum field theory
status: proved
checked: CHECKED by hand the determinant bound, chord scaling and perturbation identity.
source: https://arxiv.org/pdf/2612.36741v1 §2.4 pp. 36–38 Lemmas 2.15–2.16 and equation (2.52)
found: 2026-12-29
---

## Statement

PROVED. In a fixed finite connected oriented graph with at least one edge let $B$ be the incidence matrix, $Bj=p$ with $\sum p_v=0$. Let $T=\operatorname{diag}(1/\rho_e)$ with positive conductances ordered $\rho_1\ge\cdots\ge\rho_m$. Use $u_0=\rho_1$, $u_i=\rho_{i+1}/\rho_i$. Minimize
$$\tfrac12 j^TTj+\tfrac12 j^TAj+b^Tj$$
with $A$ symmetric, $A,b$ smooth and bounded up to the closed ratio cube near $u_0=0$. For sufficiently small positive $u_0$ the minimizer $j_A$ is unique and smooth up to all ratio faces. With $j_0$ the minimizer for $A=b=0$, $(j_A-j_0)/u_0$ also extends smoothly. Values at a degenerate face are extensions, not minimizations with infinite coefficients.

## Why it works

PROVED. Greedily accept edges in that order unless they close a cycle. Write $j=a+Cz$ for a fixed feasible tree flow $a$ and fundamental cycle matrix $C$ with identity chord rows. Put $D=\operatorname{diag}(\rho_e:e\text{ chord})$, $M=C^TTC$. Each nontrivial ratio in $DC^TT$ uses a later chord over an earlier tree edge, hence is a product of $u_i$. CHECKED. $DM$ is similar in the interior to $D^{1/2}MD^{1/2}\ge I$, so its smooth extension has determinant at least one. Thus
$$j_0=a-C(DM)^{-1}DC^TTa,\qquad K=C(DM)^{-1}DC^T=u_0\widetilde K.$$
Subtracting the two stationarity conditions gives $j_A-j_0=-(I+KA)^{-1}K(Aj_0+b)$. On a tree the correction is zero.

## Limits

CHECKED. Two parallel edges carrying one unit split it in the ratio $\rho_1:\rho_2$. The origin alone forgets the limit. No graph-size-uniform derivative estimate, no check of the earlier surface plumbing theorem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED worth testing as an auxiliary estimate. On a blocked quadratic flux network compare the residual Hessian on cycles with the diagonal resistance form. Test $\|K^{1/2}AK^{1/2}\|<1$ and sum the correction over winding channels uniformly in the cutoff. Failure at a single scale kills this perturbative argument. The quadratic calculation also works for U(1), so selectivity must enter in the residual or its cancellation.
