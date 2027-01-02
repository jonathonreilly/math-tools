---
name: First Lyapunov coefficient by averaged area change
does: Recover the radial cubic coefficient of a planar recurrence from a log determinant and a quadratic drift.
use_when: The return map is implicit but its area factor is simple in another coordinate system.
kind: computation-to-proof
field: Bifurcation theory
status: proved
checked: Codex checked the mixed coefficient, coordinate cancellation and factor four.
source: https://arxiv.org/pdf/2612.35939v1 §6 Lemma 5 and Prop. 7, Eqs. (20)–(24), pp. 19–21
found: 2026-12-26
---

## Statement

PROVED. Let a smooth real map $T(u,v)=(v,\Psi(u,v))$ fix $(t,t)$, with $\Psi_u=-1,\ \Psi_v=2k,\ k=\cos\theta,\ 0<\theta<\pi,\ k\notin\{0,-1/2\}$. In complex normal coordinates with linear parametrization $qz+\bar q\bar z,\ q=(1,e^{i\theta})^\top$, write the map as $e^{i\theta}z(1+d|z|^2)+O(|z|^4)$. Let $J$ be the log absolute Jacobian determinant computed in any smooth local coordinate system and pulled back to $(u,v)$. At the fixed point, with $D=\partial_{uu}+2k\partial_{uv}+\partial_{vv}$,
$$
4\operatorname{Re}d=DJ+\frac{D\Psi}{2(1-k)}(J_u+J_v).
$$

## Why it works

CHECKED using CITED nonresonant normal form. In normal coordinates a coordinate change adds $\nu\circ R-\nu$ to the log determinant. Its $z\bar z$ coefficient vanishes because $R$ is rotation up to cubic terms. The determinant is $|R_z|^2-|R_{\bar z}|^2=1+4\operatorname{Re}d\,|z|^2+O(|z|^3)$. Both components of the parametrization have the same mixed coefficient $m$ by the shift equation. The second equation gives $m=D\Psi+(2k-1)m$. Pulling back $J$ gives the formula. If $J=J(v)$, its curvature and slope times the mean shift are all that remain.

## Limits

Dropping the drift can reverse the sign. Rescaling $q$ rescales the coefficient quadratically. Resonances, transversality, and suspension across switching surfaces need separate work. I did not verify the complete global crossing construction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A two-variable return near an elliptic fixed point would be needed first. A negative area drift would still allow expansion in another direction.
