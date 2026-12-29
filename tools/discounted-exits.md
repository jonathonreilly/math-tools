---
name: Discounted distance construction of a common isolating block
does: Keep entrance and exit faces fixed during small perturbations of a flow.
use_when: A maximal invariant set is isolated but a smooth transverse boundary is unavailable.
kind: construction
field: Dynamical systems
status: proved
checked: Codex checked endpoint exclusion, the exponential shift and perturbation size.
source: https://hexagonmath.org/2612.07595v1 §5.4–5.6, blocks, flux persistence and nonconstant trajectory
found: 2026-12-28
---

## Statement

PROVED — For a smooth flow $\varphi_t$ on a Euclidean space, let compact $K$ have maximal entire invariant subset $S\subset\operatorname{int}K$. Put $d(x)=\min(1,\operatorname{dist}(x,K))$. Choose $W>0$, $0<\eta<1$ so staying in $d\le\eta$ throughout $[-W,W]$ implies $x\in\operatorname{int}K$. Choose $0<\alpha<\eta e^{-W}$ and $T>W$ with $e^{-T}<\alpha$. Define
$$b_\pm(x)=\max_{0\le t\le T}e^{-t}d(\varphi_{\pm t}x),\qquad B=\{b_\pm\le\alpha\text{ both}\}.$$
Then $S\subset\operatorname{int}B\subseteq B\subset\operatorname{int}K$. In $B$ the face $b_+=\alpha$ is strict forward exit and $b_-=\alpha$ strict backward exit, also for nearby flows satisfying $\|\tilde\varphi_u x-\varphi_u x\|\le\varepsilon|u|$ locally uniformly near those faces for small signed $u$, with sufficiently small $\varepsilon$.

## Why it works

CHECKED — Otherwise longer and longer centered segments in shrinking neighborhoods of $K$ would give a limiting entire orbit with midpoint outside its interior. This proves existence of $W,\eta$. For $x\in B$ undo the discount up to $W$ to get interior containment. On a face the maximizing time avoids both endpoints since $d(x)=0$ and $e^{-T}<\alpha$. Uniformly near that compact face the removed and appended short time intervals cannot contain a maximum. Thus $b_\pm(\varphi_u x)=e^{\pm u}b_\pm(x)$ locally. Finite-time Lipschitz continuity makes the perturbed error at most a constant times $\varepsilon|u|$, preserving the signs.

## Limits

Small uniform position error without the factor $|u|$ is insufficient for immediate crossing. To compare the entire sets in a larger varying region, one also needs upper semicontinuity and exclusion of its boundary. The paper identifies the exit quotient by stopped flows and uses a sphere retract to rule out just two hyperbolic equilibria. I did not verify the underlying discretization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A fixed finite blocking map need not be invertible in time, and an isolated invariant set does not by itself give a correlation length.
