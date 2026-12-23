---
name: Two-copy flow cancellation in a twist Hessian
does: Lower-bound a static free-energy curvature using a circulation and its explicit occupation cost.
use_when: A doubled Hamiltonian admits positive hopping channels and opposite midpoint phases make the mixed current an exact gradient.
kind: bound
field: Mathematical physics
status: proved
checked: Codex checked the doubled normalization, anchor endpoints and flow cancellation by hand. No replay of the paper's partial Lean files.
source: Hexagon 2612.05908v1 [§§2–3, Proposition 3.1, pp. 3–6 and Table 1, p. 12](https://hexagonmath.org/pdf/2612.05908v1#page=5)
found: 2026-12-22
---

## Statement

PROVED. On a finite connected undirected graph use grand-canonical bosons at $0<\beta<\infty$ with
$$H=-\sum_{x,y}t_{xy}b_x^\dagger b_y+\sum_x\big[U_x n_x(n_x-1)/2-\mu_x n_x\big].$$
Sum ordered edges, $t_{xy}=t_{yx}>0$ there, $\mu_x$ real, $U_x>0$ or hard core (occupations 0,1, omit the quadratic term). $n_x=b_x^\dagger b_x$. Let $\Upsilon(A)$ be the second derivative at zero of $-\beta^{-1}\log\mathrm{Tr}\exp(-\beta H(\epsilon))$ after multiplying each hop by $e^{i\epsilon A_{xy}}$ for real antisymmetric $A$. Write $S_{xu}=\langle b_x^\dagger b_u+b_u b_x^\dagger\rangle/2$ in the untwisted thermal state. It is positive off-diagonal by the one-particle sector, and on the diagonal equals $1/2$ at hard sites or $\langle n_x\rangle+1/2$ otherwise.

In two independent copies put $m_u=b_{1u}^\dagger b_{2u}+b_{2u}^\dagger b_{1u}$, $K_{xy}=\sum_{i=1}^2 b_{ix}^\dagger b_{iy}$. For each anchor $u$ choose a real antisymmetric edge flow $I_u$ with $\sum_y I_u(x,y)=0$. With $\{X,Y\}=XY+YX$ define
$$B_{xy}=t_{xy}^{-1}\sum_u \frac{I_u(x,y)m_u}{S_{xu}S_{yu}},\qquad
D_B=\tfrac14\sum_{x,y}t_{xy}\langle\{B_{xy},\{B_{xy},K_{xy}\}\}\rangle_{\otimes2}.$$
Then $\Upsilon(A)D_B\ge2(\sum_{u,x,y}A_{xy}I_u(x,y))^2$.

## Why it works

Fold copies into $(b_1+b_2)/\sqrt2$ and $(b_1-b_2)/(i\sqrt2)$. In the folded basis $m$ is diagonal and the off-diagonal entries of $H^{(2)}$ are nonpositive. Termwise trace comparison makes the phase Hessian positive semidefinite. Give both channels phase $A$ and add opposite auxiliary phases using the midpoint of the two diagonal $B$ values at a hop. Multiplication by a midpoint is a half anticommutator.

CHECKED. In the cross channel $X_{xy}=b_{1x}^\dagger b_{2y}+b_{2x}^\dagger b_{1y}$, only terms preserving each copy number survive. $\langle\{m_u,X_{xy}\}/2\rangle=2S_{xu}S_{yu}$, including $u=x$ where the two orderings give $\langle b_x b_x^\dagger+n_x\rangle S_{xy}$. With $E_{uv}$ the single-copy Duhamel pairing of physical current with $b_u^\dagger b_v$, the paired expression divided by $2S_{xu}S_{yu}$ is $E_{uy}/S_{yu}-E_{ux}/S_{xu}$. Both sums vanish by the two zero marginals of $I_u$. Thus the mixed entry is $2\sum AI$, physical entry $2\Upsilon$, auxiliary entry at most $D_B$. Take the determinant.

## Limits

The price can diverge as correlations shrink. Projection to fixed separate particle numbers can break positivity. Cooling the Hessian and differentiating a degenerate ground energy can disagree. Table 1 reports Lean support for finite hard-core pieces only, excluding positivity of the full form and Proposition 3.1. I did not check the soft-sector tail or the thermodynamic limit.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested for a mixed Wilson response. First test whether transport of the anchor around each active loop fixes its color axis. CHECKED. Two generic adjoint rotations about distinct axes have no nonzero common fixed vector, so a universal constant transported anchor fails. A scalar gauge-invariant replacement would still need a positive fold and a route from a stiffness lower bound to a pressure upper bound.
