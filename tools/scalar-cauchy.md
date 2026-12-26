---
name: Scalarizing two prescribed Cauchy pairs
does: Replace a symmetric conductivity by one scalar coefficient preserving two voltage traces and both weak flux functionals.
use_when: Two responses must match exactly and fine oscillation of the coefficient is permitted.
kind: construction
field: Elliptic PDE and differential inclusions
status: proved
checked: CHECKED by Codex for the laminate fractions, symbol constraints, correction and limit. The exhaustion and local estimates were not fully verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Nonuniqueness-for-Bounded-Measurable-Scalar-Conductivities-in-Three-Dimensions-September-23-2026/paper.pdf §3.1–3.6, exact scalarization theorem
found: 2026-12-22
---

## Statement

**PROVED** Let $U\subset\mathbb R^3$ be bounded Lipschitz, $A$ measurable symmetric with $0<c_0 I\le A\le C_0 I$ almost everywhere and $u_j\in H^1(U)$ real weak solutions of $\mathrm{div}(A\nabla u_j)=0$, $j=1,2$. On an open cover up to a null set assume smooth data. On each patch a fixed subset of the two gradients is independent everywhere and the remaining potentials are constant affine combinations of the selected potentials, allowing both constant. Then for some scalar measurable $a\le\gamma\le b$ and $v_j-u_j\in H^1_0(U)$,
\[
 \int_U\gamma\nabla v_j\cdot\nabla\psi
 =\int_U A\nabla u_j\cdot\nabla\psi\qquad(\psi\in H^1(U),\ j=1,2).
\]
One may take $M=2C_0$, $l=1-\sqrt{1-c_0/M}$, $a=Ml^3/2$, $b=16M$.

## Why it works

**PROVED** In an eigenframe, realize eigenvalues $\alpha_i$ by eight scalar leaves $M\prod_i(1\pm\sqrt{1-\alpha_i/M})$. Join each sign pair in direction $i$ by harmonic averaging normally and arithmetic averaging tangentially. Each successive step fixes one eigenvalue. Varying one child has invertible diagonal derivative for a positive fraction, so small errors stay in an open class of admissible joins.

**CHECKED** For children $A^s$ with fractions $\theta_s$ and parent $A_0$, write $q_s=A^s_d/(A_0)_d$ for normal direction $d$. Use preliminary fractions $\eta_s=\theta_s/q_s$ and matrices $B_d^s=(A_0)_d$, $B_T^s=q_s A_T^s$. Then $\sum\eta_s=1$, $\sum\eta_s q_s=1$, $\sum\eta_s B^s=A_0$. The jump has zero normal row. Stretching by $q_s$ normally pushes the density to $A^s$, restoring $\theta_s$. Interpolate the stretch and flux with the same cut-off oscillation to keep that identity along the joining path.

In coordinates starting with the $h=1$ or $2$ independent potentials, the flux density has symmetric leading block. On this matrix space let $D(\xi)G=\xi^tG$ and $Q=DD^*$. The map is onto for $\xi\ne0$ by free last-row entries or by symmetric matrices acting on a nonzero leading vector. Thus $P=\det(Q)I-D^*\operatorname{adj}(Q)D$ kills divergence and spans its kernel at nonzero frequency. Apply $P(\partial)$ to a compact cutoff times a periodic $2h$-fold primitive scaled by $k^{-2h}$. Differentiating the cutoff costs $O(1/k)$ while the constraints stay exact. The synchronized stretch uses a first primitive divided by $k$ in direction $d$. Push gradients and fluxes by $J^{-t}$ and $J/|\det J|$ respectively. For residual $R=F-CE$ with independent gradient columns $E$ and symmetric $E^tR$, add
\[
 H=RE^\dagger+(E^\dagger)^tR^t-(E^\dagger)^t(E^tR)E^\dagger,
 \qquad E^\dagger=(E^tE)^{-1}E^t .
\]
Then $H=H^t$, $HE=R$. Shrink the patch before raising frequency.

**PROVED** Exhaust the finite trees on compact boxes to approximate weakly by coefficients within $2^{-j}$ of scalar outside sets of measure below $2^{-j}$. On the weak compact metric closure of admissible gradient/flux pairs, finite-rank projections and Baire give continuity points into strong $L^2$. Approximate such a point. Along an almost everywhere convergent subsequence the common scalar is $(E:F)/|E|^2$ where $E\ne0$, and $F=0$ elsewhere by ellipticity bounds. Traces and weak flux constraints pass to the limit.

## Limits

This supplies only the two chosen pairs and their span. No global lower bound on the gradient singular values is needed, but local rank charts are essential. Weak convergence alone could lose the constitutive relation. The library's polynomial annihilator covers the linear algebra primitive. The additional step here synchronizes the coordinate change with a constrained wave.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use for a Wilson bound. A proposed replacement matching two cut probes should first be tested on a third independent character. The construction gives no partition normalization.
- **ARGUED · Finite-measurement Calderón recovery (2026-12-22), untested beyond these hypotheses.** Test whether prescribed data allow the rank charts and whether any extra coefficient regularity survives the oscillations.
