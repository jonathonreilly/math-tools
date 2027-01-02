---
name: Short-loop tilting of a diffusion
does: Recover the joint law of the divergence-free part of a bounded random drift and one tracer from the trajectory law.
use_when: A signal is proportional to path length but the cost of changing the shifted dynamics depends only on duration.
kind: rigidity
field: Stochastic inverse problems
status: proved
checked: CHECKED by hand the second-moment estimate, Fourier projection and free-path variance. Continuity of the inverse not independently checked.
source: https://hexagonmath.org/2612.09458v1 Thm 1 and (2.2)–(2.3), §§2.1–2.3 pp. 3–6
found: 2026-12-29
---

## Statement

PROVED. On \([0,T]\times\mathbb T^d,\ 0<T<\infty\), draw a measurable drift \(u\) of essential norm at most a fixed \(M\), with a Borel law in the weak-star ball modulo null sets. Conditional on it run \(dY=u(t,Y)dt+\sqrt{2D}\,dW\) with \(D>0\) and common initial law \(\nu\), possibly a point mass. The law of the entire path determines that of \((Pu,Y)\) where \(P\) is spatial \(L^2\) projection onto solenoidal fields including constants. For step velocity \(v\) on disjoint trip intervals of total duration \(\eta\), each of integer vector displacement, set \(\ell_t=\int_0^t v,\ L=\int |v|\),
\[
 H=\exp\{(2D)^{-1}\int v\cdot dY-(4D)^{-1}\int|v|^2\},\quad
 A=(2D)^{-1}\int v\cdot u(t,Y_t+\ell_t)dt .
\]
Use continuous lifts for increments. For measurable \(|F|\le1\),
\[
 |E[H F(Y-\ell)]-E[e^A F(Y)]|\le e^{ML/(2D)}\sqrt{e^{2M^2\eta/D}-1}.
\]

## Why it works

CHECKED. Removing the drift from the tilt gives a Girsanov density adding \(v\). After subtracting the trip the new drift differs only on the trips by at most \(2M\). The second likelihood has second moment at most \(e^{2M^2\eta/D}\). Apply Cauchy–Schwarz. PROVED. Run \(0,a,a+k,k\) for integer \(k\) in vanishing time. Integrate over start times and \(a\) on the torus before passing to the limit by translation continuity. The detour cancels. Repeating disjoint trips determines all joint moments against bounded tests of the exponentiated circulations and path indicators. Compact ranges give determinacy. Taking logs and spatial Fourier coefficients reads \(1_{p\cdot k=0}\,k\cdot\widehat u(p)\) after multiplying by \(2D\). Integer vectors orthogonal to \(p\) span its perpendicular, and all directions work at zero.

## Limits

This requires the path law, not a single realized sample. CHECKED for zero drift, the observable tilt has second moment (exp(int |v|^2/(2D))), at least (exp(L^2/(2Deta))). The small comparison error gives no uniform sampling bound.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, failed as a direct gap estimate. A short trip still costs exponentially in inverse duration in the free case and additive circulations cannot see commutator ordering. A nonabelian version would need path ordering and a different norm.
