---
name: Matching a Floquet harmonic and its group velocity
does: Makes the squared radiation norm grow at least as the square root of time from a normalized packet.
use_when: A quadratic source radiates into a wave field with a different dispersion law.
kind: construction
field: Dispersive PDE
status: proved
checked: Codex · Checked phase errors and integrated volume scaling. Did not rederive the matching root or the nonlinear shooting step.
source: https://hexagonmath.org/2612.07473v1 §§3–4, Proposition 4.1(b,c), pp. 10–12
found: 2026-12-26
---

## Statement

**CHECKED** isolated form of the packet estimate **PROVED** in the paper. In $\mathbb R^3$ take $p>0$, $e$ a unit vector, $\nu$ real $C^2$ near $p$, $\nu(p)=p+1/2$, $\nu'(p)=1$. Write $f_\rho(t)=e^{-i\nu(\rho)t}g_\rho(t)$ with $g_\rho$ measurable and uniformly bounded and Lipschitz in $\rho$ uniformly in time. Let $X$ be bounded and measurable and $X(t)e^{-it}g_p(t)^2$ periodic with nonzero mean. Choose a nonzero, smooth, nonnegative even bump $\chi$ supported in the unit ball and put $b(\xi)=\delta^{-3/2}\chi((\xi-pe)/\delta)$, $\delta=dL^{-1/2}$. Define
\[
 I(k)=\int_0^L e^{it|k|}X(t)\int b(\xi)b(k-\xi)f_{|\xi|}(t)f_{|k-\xi|}(t)\,d\xi\,dt .
\]
For fixed sufficiently small $d>0$ and all sufficiently large $L$, $\int|I(k)|^2dk\gtrsim L^{1/2}$ with constants depending on the data and $d$.

## Why it works

**CHECKED.** On the overlap the two inputs are nearly parallel, so the triangle deficit is $O(\delta^2)$. Stationarity of $\nu(\rho)-\rho$ gives phase mismatch $-1+O(\delta^2)$. The normalized time integral differs from the mean by $O(d^2+\delta+L^{-1})$. The nonnegative convolution is bounded below near $2pe$ on a ball of radius $c\delta$. Hence the squared norm costs $L^2\delta^3$.

## Limits

Simple phase matching leaves a linear error and typically needs a much narrower packet. The paper constructs the periodic background with an auxiliary packet and uses polynomial control and shooting to treat the full system. This estimate assumes the matching data.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** This tests secular growth of a driven classical system. The positive Euclidean transfer semigroup supplies neither a periodic drive nor these oscillatory modes.
