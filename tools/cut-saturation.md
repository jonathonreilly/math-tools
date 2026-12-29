---
name: Two ways to saturate a least cut on an infinite end
does: Recover the least full separating area as the limiting flux of finite-height potentials without paying the volume of the end.
use_when: A saturating constitutive law has a bounded local loss but its integral over the whole domain could diverge.
kind: comparison
field: Geometric variational problems
status: proved
checked: Codex checked the two limiting orders, the decay threshold and an optimized conditional rate.
source: OpenAI math [260.06 §3, coarea lower bound for the flux](https://github.com/openai/math/blob/25d68c071b/preprints/The-nonmaximal-anti-de-Sitter-Penrose-Inequality-and-original-data-rigidity-October-5-2026/paper.pdf) and [260.07 §6, electrostatic flux saturation](https://github.com/openai/math/blob/25d68c071b/preprints/The-Penrose-inequality-for-maximal-asymptotically-hyperbolic-initial-data-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $A$ be the infimum of areas of full smooth cuts separating the compact inner boundary of a smooth one-ended three-dimensional exterior from infinity. Include every piece of the boundary of the connected outer domain. For each $D>0$ suppose $0\le f_D\le D$ is locally $C^1$ up to the boundary with value $D$ there and uniform limit zero at infinity. Put $s=|df_D|$, $X=t(s)\nabla f_D/s$, zero at critical points, with $s^2=t/(1-t^{3/2})$, $0\le t<1$. Assume $\operatorname{div}X=0$, $D F_D=\int st(s)$ where $F_D$ is the inward flux across a distant sphere. Suppose
\[
 \operatorname{Vol}\{f_D>\lambda D\}\le V_\lambda<\infty\quad(0<\lambda<1)
\]
uniformly in $D$. Then for $C_0=\sup_{s\ge0}s(1-t(s))$,
\[
 (1-\lambda)A-C_0V_\lambda/D\le F_D\le A,\qquad F_D\to A .
\]

## Why it works

**PROVED** The upper bound is conservation and $|X|\le1$. On the truncated superlevel, replace $st$ by $s$ at bounded cost since $1-t=O(s^{-2})$ at infinity. Coarea charges at least $A$ per level. For rough levels use finite perimeter, smooth approximation retaining the inner collar, and fill bounded complementary components. First increase $D$, then decrease $\lambda$.

**PROVED** Alternative in 260.07. On an end uniformly asymptotic to $dr^2/(1+r^2)+r^2d\omega^2$, assume $f_D,s=O_D(r^{-1})$. Set $\zeta=\min(1,(R/r)^b)$, $4/3<b<2$, one on the core. The Legendre law in [saturating-stress](saturating-stress.md) gives $st\ge\zeta s-\tfrac43(1-\sqrt{1-\zeta^{3/2}})$. Radial projection to a transverse sphere in $[R/2,R]$ bounds new cap area by $(1+o_R(1))$ times weighted discarded area. Thus weighted coarea gives $F_D\ge(1-o_R(1))A-C_R/D$. Fix $R$ first.

**CHECKED** The tail cost is bounded by a multiple of $\int_R^\infty r^{1-3b/2}dr$, finite exactly above $4/3$. In the first proof if $V_\lambda\le C\lambda^{-p}$, $p>0$, choose $\lambda=D^{-1/(p+1)}$ for error $O(D^{-1/(p+1)})$.

## Limits

**CITED** Coarea and perimeter approximation. The stated energy identity requires the boundary term at infinity to vanish. I did not verify Dirichlet solvability or the uniform barrier for the papers’ exteriors.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — A bottleneck cut of the configuration measure would also require a uniform superlevel bound and a comparison to the physical transfer operator. A loss proportional to the number of links defeats the proposed use. No such comparison found.
