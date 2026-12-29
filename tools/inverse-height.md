---
name: Inverse-height calibration on a half-cylinder
does: Express the energy excess of every lower profile as two squares using one increasing solution.
use_when: A scalar elliptic solution sweeps out a pointwise interval and approaches a limiting equilibrium.
kind: comparison
field: Semilinear elliptic equations
status: proved
checked: Codex differentiated the inverse field and checked truncation at the limiting profile.
source: https://hexagonmath.org/2612.07577v1 §1 cylinder theorem and §9.1–9.2, identity for lower profiles
found: 2026-12-28
---

## Statement

PROVED — Let $d\ge2$, $\omega\subset\mathbb R^{d-1}$ smooth bounded connected, $D=\{(y,t):y\in\omega,t>\tau(y)\}$ with flat base $\tau=0$ or bounded interior-smooth $\tau$ making $D$ uniformly $C^{2,\gamma}$, $0<\gamma\le1$. Suppose $f\in C^{1,\gamma}([0,\infty))$ vanishes at 0 and 1, is positive between and negative above, $f'(0)>0>f'(1)$. Take a bounded positive classical solution $-\Delta u=f(u)$ with continuous zero Dirichlet data. It increases strictly in $t$, with $u_t>0$ and limit $w$ in $C^1(\bar\omega)$. Set $F(s)=\int_0^s f$, $E(v)=\int_\omega(|\nabla v|^2/2-F(v))$. Evaluate $(P,Q)=(\nabla_y u,u_t)$ at the height where $u=s$, taking $(\nabla w,0)$ at $s=w(y)$. For $v\in H^1_0(\omega)$, $0\le v\le w$ almost everywhere,
$$2(E(v)-E(w))=\int_\omega(|\nabla v-P(y,v)|^2+Q(y,v)^2).$$
This is positive unless $v=w$ almost everywhere.

## Why it works

CHECKED — The height derivatives are $-P/Q,1/Q$, hence at fixed $s$, $\operatorname{div}_yP+\partial_s(|P|^2+Q^2)/2=-f(s)$. Integrate the divergence of $\int_0^{v_R}P(y,s)ds$ with $v_R=\min(v,u(\cdot,R))$ to avoid dividing by zero. The bounded gradient estimate of §9.1 makes this vector $O(\operatorname{dist}(y,\partial\omega))$, so a strip cutoff costs $O(\delta)$ at width $\delta$. On $\{v=w\}$ gradients agree almost everywhere, giving $H^1$ convergence after truncation. Complete the square and subtract the identity for $w$. Hopf gives positivity of $Q$ even at zero on the open base.

## Limits

Strictness need not have a uniform modulus. I checked the calculation conditional on monotonicity, boundary estimates and convergence. The paper proves these separately and also constructs the inverse correspondence by finite-cylinder minimization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A matrix-valued holonomy lacks the ordered inverse level sets. Even a scalar calibration would need a cutoff-independent lower bound on the squares relative to variance.
