---
name: Commuting transport resolvent for integrated flux
does: Replace a time integral of a quadratic flux by endpoints and a square-root frequency remainder.
use_when: Two transport derivatives commute and one has a strictly positive transverse speed.
kind: decay-and-gaps
field: Nonresistive magnetohydrodynamics
status: proved
checked: Codex checked the commutator, slice pairing, sign and parameter optimization by hand.
source: Hexagon 2612.05902v1 [§5.2, (5.5)–(5.7), pp. 30–32](https://hexagonmath.org/pdf/2612.05902v1#page=30)
found: 2026-12-22
---

## Statement

PROVED, smooth version. On $[a,c]\times\mathbb R^3$ let $u,b$ be smooth, real, rapidly decreasing solenoidal vector fields. Set $B=e_3+b$, assume $1/2\le B_3\le3/2$, and require $D_t b=D_Bu$, with $D_t=\partial_t+u\cdot\nabla$, $D_B=B\cdot\nabla$. For $F=u\otimes b-b\otimes u$ take row divergence, $M(t)=\int\|b(\cdot,x_3,t)\|_{L^2(\mathbb R^2)}dx_3$. At $\xi=(\xi_h,z)$ the unitary spatial Fourier transform satisfies
$$\left|\int_a^c\widehat{\mathrm{div}F}(t,\xi)\,dt\right|
\lesssim |\xi|\left[M(a)^2+M(c)^2+|z|^{1/2}\int_a^c M(t)\|u(t)\|_2\,dt\right]$$
with an absolute constant. A single vertical moment suffices since $M^2\lesssim\|b\|_2\|x_3b\|_2$.

## Why it works

CHECKED. The equation is exactly $[D_t,D_B]=0$. For $\lambda>0$, $R=(D_B+\lambda)^{-1}$ thus commutes with $D_t$ (integrate transport against $e^{-\lambda s}$). Pair the resolvent equation with its solution on each plane. The boundary term is $\frac12\partial_3\int B_3|Rg|^2$, so
$$\|Rg\|_{L^\infty_3 L^2_h}+\sqrt\lambda\|Rg\|_2\lesssim
\min(\|g\|_{L^1_3 L^2_h},\lambda^{-1/2}\|g\|_2).$$
Put $\Phi=e^{-iX\cdot\xi}$, $q=-R(b\cdot\nabla\Phi)$, $w=D_t\Phi$. As $b\cdot\nabla\Phi=(D_B+iz)\Phi$, $D_t q=-w+(\lambda-iz)Rw$. Differentiate $\int bq$ without conjugating. Moving $D_B$ off $u$ gives $\int(F\nabla\Phi+\lambda uq+(\lambda-iz)bRw)$. The last two terms cost $O(|\xi|(\sqrt\lambda+|z|/\sqrt\lambda)M\|u\|_2)$. Take $\lambda=|z|$ or pass down to zero after time integration.

## Limits

The sign of the transverse flux and the commutator both matter. An absolute value inside the time integral loses the cancellation. I did not verify the full nonlinear bootstrap or rough-data limit.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, direct covariant substitution fails. For covariant derivatives the commutator inserts curvature. Even a constant noncommuting pair gives $[D_1,D_2]f=[[A_1,A_2],f]$ on constant adjoint tests. A viable variant would need to control the inserted resolvents uniformly as $\lambda$ vanishes.
