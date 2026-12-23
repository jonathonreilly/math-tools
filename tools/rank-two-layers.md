---
name: Realizing a planar conductivity by two levels of layers
does: Construct a laminate for any admissible positive phase-mean penalty matrix.
use_when: Two anisotropic planar phases act on one scalar potential with fixed volume fractions.
kind: construction
field: Homogenization
status: proved
checked: CHECKED here by hand, determinant sandwich, quadratic roots and the final congruence
source: https://arxiv.org/pdf/2612.32605v1 §6 pp. 16–18, Theorem 12 and Lemmas 13–14
found: 2026-12-22
---

## Statement

PROVED. Take real symmetric positive definite $2\times2$ conductivities $A,B$, fraction $0<f<1$ of $B$, $g=1-f$, $V=gA+fB$, $S=fA+gB$, $\Delta=B-A$. The effective tensor maps the imposed mean electric field to the mean current in a periodic cell with curl-free field and divergence-free current. Each such tensor is realized by a laminate of rank at most two at the same fraction. For all symmetric $Y>0$ with $\det Y$ between $\det A$ and $\det B$ inclusive, the tensors
\[
 V-fg\Delta(S+Y)^{-1}\Delta
\]
are attained. Take closure for the full closed set.

Construction. For any unit normal $m$ define $D_\lambda$ by
\[
 (1-\lambda)A+\lambda B-
 \lambda(1-\lambda)\Delta mm^t\Delta/[m^t(\lambda A+(1-\lambda)B)m].
\]
Choose $0\le\lambda\le1$ with $\det D_\lambda=\det Y$ by continuity. Write $D=D_\lambda$, take a unit $n\perp(Y+D)m$, $d=m^tYm/(m^t(Y+D)m)$, $\alpha=(1-d)(1-\lambda)$, $\beta=(1-d)\lambda$. Use roots $\phi_1<\phi_2$ of $z^2-(1+f\beta-g\alpha)z+f\beta=0$. Mix the two simple stacks $D_{\phi_i}$ in direction $n$, first share $(\phi_2-f)/(\phi_2-\phi_1)$.

## Why it works

For mean-zero gradient fluctuations $w$ with phase-mean difference $z$, subtract $(\chi-f)z$ where $\chi$ indicates $B$. The minimum remaining energy defines $fg\,z^tYz$. Unless stratified, phase differences span both directions and zero residual energy would force $z$ parallel to both, so $Y>0$. Minimizing next over $z$ gives the formula. Rotating the flux residual by a quarter turn $J$ exchanges solenoidal and gradient fields. The dual penalty satisfies $Y_dJY=J$. CHECKED $JY^{-1}J^t=Y/\det Y$, so monotonicity under the two pointwise bounds for $\sigma_d=\sigma/\det\sigma$ gives the determinant interval. Stratified cells already use one stack.

CHECKED the quadratic has values $f\beta,-fgd,g\alpha$ at $0,f,1$, fixing legal shares. The source minimizes the four leaf energies at fixed $z$ and gets penalty $T^t DT$ where $Tn=\eta n,Tm=-m/\eta$, $\eta^2=m^tDm/(m^tYm)$. This equals $Y$ since the $m,m$ and $n,m$ entries match in this basis and determinants agree.

## Limits

One potential in two dimensions only. An inverse of $\Delta$ is never needed. I did not independently reconstruct the entire four-leaf minimization or homogenization limit.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. The planar duality between gradients and rotated fluxes has no matching scalar interpretation for nonabelian four-dimensional transport.
- Milton’s one-potential semidefinite case (2026-12-22) — ARGUED test whether the penalty and recovery parameters stay controlled as a phase loses coercivity.
