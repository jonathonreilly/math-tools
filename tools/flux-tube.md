---
name: Boundary alignment despite trapped trajectories
does: Propagate vanishing of a transported bivector by estimating travel time in transverse flux measure.
use_when: A solenoidal flow has a strict potential but some trajectories may approach interior critical points forever.
kind: rigidity
field: Dynamical systems
status: proved
checked: Codex checked the Lie derivative sign, flow injectivity, and passage from almost every hit to every regular point.
source: OpenAI math [260.02 §9, Global electric alignment](https://github.com/openai/math/blob/25d68c071b/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Extracted interior argument. Let $M$ be an oriented Riemannian manifold with smooth boundary, smooth up to the boundary fields $E,X$ and smooth real function $p$. Suppose $\{|p|\ge c\}$ is compact for every $c>0$,
\[
 \operatorname{div}E=0,\qquad d(\iota_X\iota_E\,dV)=0,\qquad
 dp=fE^\flat,\quad f>0\ \text{in the interior}.
\]
If $X\wedge E=0$ on the boundary then $X\wedge E=0$ everywhere. The application has $f=(n-2)u$ for a lapse $u$ in dimension $n\ge4$.

## Why it works

**PROVED** On a relatively compact regular patch $\Pi$ of $p=p_0\ne0$ run $V=\operatorname{sgn}(p_0)E$ to its first boundary hit at time $T(y)$, possibly infinite. Until then $|p|$ increases strictly, so all points stay in the compact superlevel $K$. Uniqueness and no return to $\Pi$ give an injective tube. For positive transverse flux $dF=\iota_V dV_g|_\Pi$, preservation of volume gives
\[
 \int_\Pi T(y)\,dF(y)\le\operatorname{Vol}(K).
\]
Thus almost every trajectory hits the boundary. Compact confinement excludes finite-time escape and uniqueness excludes arrival at a zero in finite time.

**CHECKED** Cartan's formula gives $[X,E]=-(\operatorname{div}X)E$, so $\mathcal L_E(X\wedge E)=0$. Pulling back from the hit kills this bivector on a full-flux subset. Every open subpatch has positive flux. Continuity handles its complement, then the regular zero level by $dp(E)>0$. At $E=0$ the claim is automatic.

## Limits

**ARGUED** The hitting statement remains almost everywhere. A recurrent region without strict potential defeats tube injectivity. I did not check the separate null-horizon argument that supplies the boundary condition.

## Tried on

- **CHECKED** Yang–Mills (2026-12-28) — A smooth divergence-free field on a compact boundaryless configuration manifold has $\int dp(E)\,dV=0$ by integration by parts. The proposed strict sign forces $E=0$. No direct periodic transfer.
- **ARGUED** Stationary black-hole uniqueness beyond symmetry (2026-12-28) — Check whether the field equations close the double contraction. A residual current spoils transport.
