---
name: Weighted Bochner bound from one-body occupations
does: Convert a holomorphic form into a positive contraction of known trace and test only a bottom sum of curvature eigenvalues.
use_when: A pointwise curvature minimum fails but a weighted Hessian and curvature symmetries remain available.
kind: rigidity
field: Kähler geometry
status: proved
checked: CHECKED by Codex by expanding occupations, diagonalizing the contraction and minimizing against a fixed eigenvalue list.
source: https://arxiv.org/pdf/2612.36007v1 Propositions 4.2 and 4.8, Theorem 5.1, Proposition 6.1 and Corollary 6.2, pp. 11–16
found: 2026-12-26
---

## Statement

PROVED. On a closed connected Kähler manifold of complex dimension $n$, take $1\le p\le n$, $k=p(2n-p)$. Use the curvature convention with positive curvature on a round sphere. Let $s_k(R)$ sum the $k$ smallest eigenvalues of the curvature operator on **real $(1,1)$ forms**. If $s_k(R)\ge0$ everywhere, all holomorphic $p$-forms are parallel. If strictly positive somewhere as well, all vanish.

PROVED. Where $\phi\ne0$, diagonalize the Hermitian matrix of inner products of contractions $\iota_{Z_i}\phi$ in a unitary frame, divided by $|\phi|^2$, writing its eigenvalues $a_i$. The operative inequality is
$$\sum_i(2-a_i)\nabla^2_{Z_i,\bar Z_i}|\phi|^2\ \ge\
\sum_i(2-a_i)|\nabla_{Z_i}\phi|^2+|\phi|^2s_k(R).$$

## Why it works

CHECKED. In the diagonalizing frame $a_i$ is the fraction of squared coefficient mass on wedges containing $i$. Thus $0\le a_i\le1$ and $\sum a_i=p$. PROVED. Commuting the two derivatives on a holomorphic form pairs curvature against the occupations and Hessian weights. By the algebraic Bianchi identity the two real off-diagonal curvature diagonals for $i<j$ sum to twice the curvature pairing between the $ii$ and $jj$ generators. Therefore the normalized curvature term is $\mathrm{Tr}(RC)$ with entries $c_{ij}=a_i+a_j-a_ia_j$ on each such direction and $c_{ii}=2a_i-a_i^2$ on diagonal ones.

CHECKED. Each entry is $1-(1-a_i)(1-a_j)$, and counting ordered pairs gives trace $n^2-(n-p)^2=k$. In an eigenbasis of $R$, diagonal weights of $C$ still lie in $[0,1]$ and sum to $k$. Moving weight to the lowest eigenvalues gives the bound. The weights of the Hessian lie in $[1,2]$. Apply the strong maximum principle on the component containing a positive maximum. Constancy prevents that component meeting a zero.

## Limits

CITED. The full converse duality in §5 imports earlier work. Only the elementary sufficient direction is used here. ARGUED. Neither the general mixed-form rigidity argument nor all curvature sign conventions were independently reconstructed. This is a parallelism criterion, with no positive rate in the nonnegative case.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, open for a physical block. Test the three-dimensional adjoint form on transported plaquette vectors. The orthogonal complement of a unit color is a trace-two contraction, so its worst cost is the bottom two eigenvalues of their second-moment matrix. Commuting holonomies give zero. Test also on a singlet where every adjoint rotation acts trivially. A bound on color directions alone cannot control that sector.
- **Optimal curvature pinching for harmonic $(n-1,1)$ forms** — ARGUED, open in the source. Try shifting the action matrix by the orthogonal complement of the Bianchi subspace before imposing the trace cap. The occupancy argument needs modification because conjugate indices enter with opposite signs.

### Check on two holonomies

**CHECKED local application, separate from the source.** Transport two holonomies to the same basepoint. Write their unit quaternions as $U=(s,a)$, $V=(t,b)$, let $R_U,R_V$ be their adjoint rotations and put $\tau=|a|^2+|b|^2$. For a unit color $e$,
$$H=I-\tfrac14(R_U+R_U^T+R_V+R_V^T)=\tau I-aa^T-bb^T,\qquad
e^THe=\operatorname{Tr}[(I-ee^T)(aa^T+bb^T)].$$
Indeed the symmetric part of $R_U$ is $(1-2|a|^2)I+2aa^T$ by quaternion multiplication. The trace-two projection tests the two bottom eigenvalues. Put
$$d=|a\times b|^2=\tfrac12\big(1-\tfrac12\operatorname{Tr}_{2}(UVU^{-1}V^{-1})\big).$$
The vector parts of $UV$ and $VU$ differ by $2a\times b$, their scalar parts agree, and the squared distance of unit quaternions is twice one minus twice their inner product. Their inner product is the scalar part of $UV(VU)^{-1}$. The two possibly nonzero eigenvalues of $aa^T+bb^T$ have sum $\tau$ and product $d$ by its two-column Gram matrix. Hence, for $\tau>0$,
$$\lambda_{\min}(H)=\tfrac12(\tau-\sqrt{\tau^2-4d})\ge d/\tau.$$
At $\tau=0$ take the lower bound to be zero. In axes with $e$ vertical, write $a=(x,y,z)$, $b=(u,v,r)$, $A=x^2+y^2$, $B=u^2+v^2$. A second check gives
$$\tau e^THe-d=A^2+AB+B^2+(xu+yv)^2+(xz+ur)^2+(yz+vr)^2.$$
[Lean source](../work/2026-12-23/b08/Color.lean) and output check the vector difference, discriminant and polynomial inequality in this frame. The quaternion interpretation, choice of axes and spectral argument are by hand.

**ARGUED falsifiers.** Commuting pairs give $d=0$. Also test the same rotation on both legs of the invariant tensor $\sum_i e_i\otimes e_i/\sqrt3$. It fixes that vector even for perpendicular unit $a,b$, where $H$ has minimum one. This kills a direct gap inference. A useful next test would have to control relative rotations of observables in the invariant sector at fixed physical scale and bound the probability of small $d/\tau$ there. A pointwise estimate on shrinking plaquettes would lose scale.
