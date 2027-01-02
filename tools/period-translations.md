---
name: Independent translations from collinear periods
does: Implement two exact stack updates by composing the holonomies of three loops of a flat rational connection.
use_when: Available loops give one expanding direction and only parallel translations, and small path deformations must preserve the operations.
kind: construction
field: Dynamical systems and algebraic curves
status: proved
checked: CHECKED period scaling, eigenline decomposition and cancellation of affine offsets. Flatness and the monodromy trace calculation were not independently verified.
source: https://hexagonmath.org/2612.09695v2 §5, first two subsections on stack operations via periods
found: 2026-12-29
---

## Statement

PROVED. On the real manifold $\Delta=V^2+u^4>0$, $Y_i^2=1-4k_i V-4k_i^2u^4$, $k_i=r_i^4/c_i$, $(c_1,c_2)=(1,4)$, take the basepoint $u=0,V=1$, sufficiently small positive rational $r_i$, $r_2^2\ne2r_1^2$, negative $Y_i$. Use
$$\alpha=(VdV+2u^3du)/(4\Delta),\quad\beta=(Vdu-u\,dV/2)/\Delta,$$
$$dX=\begin{pmatrix}-\alpha&\beta\\u^2\beta/4&\alpha\end{pmatrix}X+
\sum_{i=1}^2 r_i\binom{dF_i/F_i-4\alpha}{u^2((u\,dZ_i-2Z_i\,du)/E_i+\beta)},$$
where $Z_i=(1+Y_i)/(2k_i)$, $F_i=Z_i-V=k_i E_i$, $E_i=Z_i^2+u^4$. Use the regular extensions at zero, substituting $Z_i=2(V+k_i u^4)/(1-Y_i)$ near $Y_i=-1$ and $1/Z_i=2k_i/(1+Y_i)$ near $+1$.

In suitable affine coordinates on $X$, the loop $(u,V)=(\sin t,\cos t)$ at fixed $r_i$ acts by $(l,r)\mapsto(\rho l,\rho^{-1}r)$, $\rho=3+2\sqrt2$. With the two double traversals of the separate ovals at $u=0,V=1$ and reversals, it generates independent unit translations. The maps survive based homotopies.

## Why it works

PROVED. Flatness permits calculation at $r_i=0$ up to conjugacy. The linear return has determinant one and eigenvalues $3\pm2\sqrt2$. The oval translations there are horizontal, nonzero and in ratio $\sqrt2$ since rescaling $r_i$ by $c_i^{1/4}$ leaves the curve unchanged in normalized coordinates.

CHECKED. For translation $p=p_++p_-$ along the two eigenlines, conjugation by the affine return with linear part $A$ translates by $Ap$. Combining available translations gives $2\sqrt2 p\pm(A-3I)p=4\sqrt2 p_\pm$. Use these as basis and the dilation fixed point as origin. Add a digit on the contracting side, dilate by $\rho^m$, then subtract the outgoing digit on the other side.

## Limits

Both components of $p$ must be nonzero. Exactness uses flatness and the matched period ratio. The lemma by itself gives no bound for arbitrary starts of an autonomous simulation.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use. A deformation-invariant affine holonomy with expanding eigenvalue is incompatible with unitary SU(2) parallel transport.
