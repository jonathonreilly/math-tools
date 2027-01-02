---
name: Stopping every control at one dual exit time
does: Price a kinked obstacle on a fixed interval of slopes and obtain a control-independent stopping bound.
use_when: Drift and volatility depend on the same unrestricted scalar control and the payoff is the minimum of two lines.
kind: comparison
field: Stochastic control
status: proved
checked: Codex checked the cancellation, boundary majorization and zero slope by hand. Feedback existence not independently verified.
source: https://arxiv.org/pdf/2612.36554v1 §§2–4 pp. 3–15, (9)–(10), (26), (38) and Theorem 4.3
found: 2026-12-28
---

## Statement

PROVED stopper side. Fix \(0\le t<T<\infty\), Brownian motion \(W\) with the usual filtration conditions, \(\mu\sigma\ne0,\ \rho>\beta\ge0,\ m,\kappa>0\). For any progressive real \(p\) with \(\mathbb E\int_t^Tp_s^2ds<\infty\), let \(X_t=x\),
\[
 dX=(\beta X+\mu p)ds+\sigma p\,dW,\quad
 dY=(\rho-\beta)Y\,ds-(\mu/\sigma)Y\,dW,\quad Y_t=y\in I=[1-\kappa,1].
\]
Stop at \(\gamma_y\), the first nonzero endpoint hit by \(Y\), capped at \(T\). Put \(U(t,y)=\mathbb E[e^{-\rho(\gamma_y-t)}m(1-Y_{\gamma_y})]\). For \(\Psi(x)=x-\kappa(x-m)_+\),
\[
 \mathbb E e^{-\rho(\gamma_y-t)}\Psi(X_{\gamma_y})\le U(t,y)+xy .
\]
Choose the minimizing \(y\) once before play. The paper proves equality in the game with its selected controller.

## Why it works

CHECKED directly, without PDE regularity. The drift of \(XY\) equals \(\rho XY\) because quadratic covariation subtracts \(\mu pY\). The stopped discounted product is a martingale by bounded \(Y\) and the square-integrable maximum of \(X\). Each endpoint or terminal slope is a supporting line of \(\Psi\). The linear dual heat problem thus lives on a fixed interval. At \(y=0\), \(Y\) stays zero, giving the discounted cap \(me^{-\rho(T-t)}\).

## Limits

Do not prescribe an absorbing intercept at zero even if it is an endpoint. A dual bound alone gives no admissible optimal controller. The paper proves strict convexity off zero with a sign-preserving diffusion for the weighted second derivative, then verifies the feedback separately.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. No common martingale cancelling all plaquette interactions has been identified.
