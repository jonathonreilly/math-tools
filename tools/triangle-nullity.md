---
name: Injective projection of triangular Hessian kernels
does: Bound the dimension of a critical locus with semidefinite diagonal blocks by projection onto one tangent hyperplane.
use_when: Three cyclic variations couple through a skew form and the three characteristic directions close with positive orientation.
kind: rigidity
field: Symplectic geometry
status: proved
checked: Codex checked the elimination signs and that null directions of the semidefinite blocks still vanish.
source: https://arxiv.org/pdf/2612.41103v1 §§2–4, pp. 5–10, Lemma 2.4 and Proposition 3.2
found: 2026-12-26
---

## Statement

PROVED (linear core). In a real symplectic space $(V^{2d},\omega)$ let $e_1+e_2+e_3=0$, $\omega(e_1,e_2)>0$, $T_i=e_i^\omega$, and $C_i$ symmetric positive semidefinite forms on $T_i$. The solutions $u_i\in T_i$ of
\[
C_i(u_i,v)+\omega(v,u_{i-1}-u_{i+1})=0\quad(v\in T_i,\ i\bmod 3)
\]
project injectively to any component, hence have dimension at most $2d-1$. In the paper these equations describe the kernel of the restricted Hessian of $-\sum_i\omega(q_i,q_{i+1})$ at oriented midpoint triangles on a smooth closed strictly convex hypersurface. The set of three-periodic exterior points has Hausdorff dimension at most $2d-1$.

## Why it works

CHECKED. Set $u_1=0$. Then $u_3-u_2=a e_1$ and $\omega(u_2,u_3)=C_2(u_2,u_2)=C_3(u_3,u_3)\ge0$. Tangency to $e_2^\omega,e_3^\omega$ makes this same number $-a^2\omega(e_1,e_2)$. Thus $a=0$. Semidefiniteness annihilates both full rows at the common vector, which then belongs to both distinct characteristic lines and vanishes.

PROVED. Take $e_i=q_{i-1}-q_{i+1}$, so $e_i=-r_iJ\nu_i$, $r_i>0$ (equivalently $e_2=q_1-q_3$ in the paper's convention). Convexity gives the strict pairing and $C_i=r_i$ times the second fundamental form. A nonsingular minor of the gradient derivative cuts out a local manifold containing the critical set. Countably many such charts suffice and $q_1-q_2+q_3$ recovers a vertex.

## Limits

Only the displayed linear argument was independently checked. The odd-period midpoint correspondence is CITED by the paper. Orientation and three-term closure are essential to this proof. Higher periods do not reduce to the same scalar sign.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. Nullity control would still allow positive eigenvalues tending to zero. Test this distinction before using stationary-point dimension as a scale-uniform bound.
- Ivrii's conjecture for outer symplectic billiards (2026-12-26) — PROVED for period three in the paper. For higher odd period, test whether fixing one variation still forces all others to vanish. Untested.
