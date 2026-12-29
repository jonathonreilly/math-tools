---
name: Reciprocal relative velocity against a moving primitive
does: Obtain uniform observation under convex or concave translation without a speed or curvature bound.
use_when: A density satisfies a continuity equation and the detector error has a bounded spatial primitive with averaged half-order time regularity.
kind: bound
field: Dispersive control
status: proved
checked: CHECKED by Codex by balancing the primitive smoothing and integration by parts errors.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/moving-line.pdf §2, Theorem 1 and §§2.1–2.2, pp. 1–4
found: 2026-12-28
---

## Statement

PROVED. Fix $T,\ell,C>0$, $0<\eta\le1$. Let a measurable moving mask $A_t=B_t+b(t)$ have almost every $B_t$ covering fraction $\eta$ or more of every interval of length $\ell$. Suppose $b$ is finite convex or concave on $[0,T]$, $1_{B_t}=a+\partial_xF$ distributionally in space, $a\ge\eta$, $F$ real, $\|F\|_\infty+\|\partial_xF\|_\infty\le C$, and
\[
 \int_0^{T-h}\|F(t+h)-F(t)\|_\infty\,dt\le C\sqrt h\quad(0<h<T).
\]
Then $T^{-1}\int_0^T\int_{A_t}|e^{it\partial_x^2}f|^2\ge c(T,\ell,\eta,C)\|f\|_2^2$ for some $c>0$.

## Why it works

Reflect if needed and subtract a supporting line at the midpoint using a Galilean boost. If observation vanishes, the Hardy square-function argument and CITED sampling select another invisible unit wave in $|\xi-c_0|\le\delta R$ with $R=|c_0|\to\infty$ for each fixed small $\delta$. Work on $[T/8,3T/8]$ for positive carrier and $[5T/8,7T/8]$ otherwise. There $m=(2c_0-b')^{-1}$ has supremum and variation $O(1/R)$ by sign and monotonicity.
 
In moving coordinates $\partial_t\rho+\partial_x(j-b'\rho)=0$ for intensity $\rho$ and current $j=2\Im(\bar u u_x)$. Demodulation gives $\|j-2c_0\rho\|_1,\|\partial_x\rho\|_1\le2\delta R$. CHECKED smoothing $F$ in time at $h=A/R^2$ costs $O(\delta R\sqrt h)$ by spatial integration by parts. Replace $\rho$ by $m(j-b'\rho)$ against $\partial_x F_h$ at cost $O(\delta T)$. The flux integral becomes the time derivative of $\int F_h\rho$ minus $\int(\partial_t F_h)\rho$. Integrating against $m$ costs $O(R^{-1}+1/(R\sqrt h))$. Choose $A$ large, then $\delta$ small, then $R$ large to leave positive mass.

## Limits

The selected time interval must have uniformly positive length. A staircase with arbitrarily many turns evades this. I did not check the almost-sure Brownian corollary.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen without a real moving-frame continuity equation of this form.
- Moving detector problem (2026-12-28) — PROVED for these paths, including static thick $B$ by taking $a$ its forward length-$\ell$ average and $F(x)=-\int_0^\ell(1-r/\ell)1_B(x+r)\,dr$.
