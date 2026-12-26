---
name: Inverse continuation clock for fixed points
does: Extend trial trajectories continuously to a common time and recover physical time at a selected fixed point.
use_when: A fixed point map requires long trajectories but a priori bounds apply only on physical prefixes at fixed points.
kind: construction
field: Nonlinear transport
status: proved
checked: Codex checked the inverse continuity and first-hit implication.
source: https://hexagonmath.org/2612.08235v1 §14, clock lemma and first-hit argument in the final proof
found: 2026-12-26
---

## Statement

PROVED for even smooth real data on $\mathbb T^2$ transported by $J\nabla(-\Delta)^{(\alpha-2)/2}\theta$, $J(x,y)=(-y,x)$, $1<\alpha<2$, with zero mode suppressed. CHECKED abstract form. Suppose the unique maximal paths $u_f$ depend continuously on the initial data on every compact interval of existence (nearby lifetimes extend past that interval). Let $N\ge0$ be continuous and $\int_0^{T_*}N(u_f)\,ds=\infty$ at each finite maximal time. For $B,T>0$ there is a continuous family of paths on $[0,T]$ agreeing with true paths through first hitting $N=B$ when starting below $B$. In the paper $N=\|\theta\|_{H^4}$ and the output includes the spatially smooth flow and inverse, uniformly in time.

## Why it works

CHECKED. Choose continuous $a\ge1$ equal to one below $B^2$ and $1+r$ above $2B^2+1$. Invert $C_f(s)=\int_0^s a(N(u_f)^2)\,dv$ with the norm evaluated at $v$. Finite lifespan forces divergence by Cauchy–Schwarz. Pick $b<T_*$ with $C_f(b)>T$. Uniform clock error there bounds inverse error because slopes are at least one. Compose with the inverse. If the resulting trial map has a fixed point starting below $B$ and every closed physical prefix there satisfies $N\le B'<B$, a first hit is impossible.

## Limits

ARGUED. Choose $B$ before taking the fixed point. It may depend on truncation. Compactness in physical time still needs separate uniform bounds. I did not verify the moving strip estimates or the asserted singular trajectory.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use without a scale evolution and a bound on every physical prefix. A terminal bound alone cannot exclude an earlier clock change.
- 3D Euler regularity (2026-12-26) — untested for constructing candidate data by a fixed point. The prefix estimate remains essential.
