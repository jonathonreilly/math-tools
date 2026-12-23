---
name: Nested least squares by two reflected walks
does: Compute a difference of constrained quadratic minima as a squared difference of resolvents of isometries.
use_when: Two admissible subspaces are nested and the weight is a shift of a reflection.
kind: comparison
field: Hilbert space methods in quantum information
status: proved
checked: Codex checked the normal equation, the exact norm factor, and a positive-contraction specialization by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000103-o2h-constant-loss/o2h-constant-loss.pdf §10.1, Theorem 10.2, proof steps 1 and 3, pp. 13–14
found: 2026-12-22
---

## Statement

**PROVED** (identity inside Theorem 10.2, abstracted from its walk). On a finite-dimensional Hilbert space take a self-adjoint involution $X$, $0<\lambda<1$, subspaces $L_-\subseteq L_+$, and a vector $b$. For each $L$ put
$$
 R_L=2P_L-I,\quad A=I-\lambda X,\quad
 a_L=(I-\lambda XR_L)^{-1}b,\qquad
 \rho_L=\min_{f\in L}\|Af-b\|^2 .
$$
Then
$$
 \rho_- - \rho_+
 =\left(\frac{1-\lambda^2}{2\lambda}\right)^2\|a_- -a_+\|^2 .
$$
All intermediate subspaces have minima between the two. **CHECKED** the identity needs neither $Xb=b$ nor a specific choice of discount, and extends to closed subspaces of any Hilbert space.

## Why it works

**CHECKED**. Write $a=f+g$ along $L\oplus L^\perp$. The inverse exists by the geometric series. The defining equation gives $Af-b=-(I+\lambda X)g$. Applying $A$ makes the right side orthogonal to $L$, so $f$ minimizes. Nested orthogonal projections onto the closed spaces $AL_\pm$ give the difference of squared errors as $\|A(f_--f_+)\|^2$. Subtract $(I+\lambda X)a=b+2\lambda Xf$ between the spaces, multiply by $A$ and use that $X$ is isometric. This preserves the square that an estimate on the separate norms would lose.

## Limits

**CHECKED**. For $d_t=\|[(XR_-)^t-(XR_+)^t]b\|/2$, the square root of the difference is at most $(1+1/\lambda)\mathbb E d_T$ with $\Pr(T=t)=(1-\lambda)\lambda^t$. Cancellation in the series can be essential. Nesting is essential for the sign. Two general contractions in place of the reflections need not satisfy the normal equation.

## Tried on

- Yang–Mills (2026-12-22) — **CHECKED** as a diagnostic, **ARGUED** open for an actual estimate. For a positive self-adjoint contraction $T$ at fixed physical time set $X=\left(\begin{smallmatrix}T&\sqrt{I-T^2}\\\sqrt{I-T^2}&-T\end{smallmatrix}\right)$, $L_-=0,\ L_+=H\oplus0$, $b=(I+X)(u,0)/2$, with $u$ a unit vector orthogonal to the vacuum. The gain is the spectral average on $u$ of
$$
 g(t)=\frac{(1-\lambda)^2(1+t)^2}{4(1+\lambda^2-2\lambda t)} .
$$
Indeed the restricted normal matrix is $I+\lambda^2-2\lambda T$ and the right side is $(1-\lambda)(I+T)u/2$. Since $g$ increases to one this only reformulates a gap if used on all such $u$. Kill any direct trace proposal with $T=0$ on an arbitrarily large excited space, since $g(0)>0$. A local construction of the two reflections would be the additional input.
