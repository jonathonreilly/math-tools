---
name: Endpoint shifts by damping the original velocity
does: Move the terminal point of a timelike path without assuming a uniform gap from the light cone.
use_when: Translations change the metric by a multiplicative factor controlled by an integrable weighted speed.
kind: construction
field: Lorentzian geometry
status: proved
checked: Codex differentiated the shift and checked the cone inequality by hand
source: https://hexagonmath.org/2612.08052v1 §3.1, Upward Gronwall shift family, and §6 trust boundary
found: 2026-12-26
---

## Statement

**PROVED** (local coordinate version). Let \(g=-d\tau^2+Q(\tau,x;dx)\) with \(Q\) positive quadratic. A smooth future timelike curve \((\tau(s),X(s))\), \(0\le s\le u\), has \(\tau'<0,\ 0<\tau\le T\le1,\ |X'|\le C\tau^{\delta-1}(-\tau')\), \(C,\delta>0\). Put \(m(t)=M(1-\log t)\), \(M>0\). Suppose along it the tube \(m(\tau)|z-X|\le b\) lies in the chart and there
\(Q(\tau,z;v)\le(1+m(\tau)|z-X|)Q(\tau,X;v)\) for all \(v\).
Set \(\Phi(t)=\int_0^t C m(r)r^{\delta-1}dr\). For a target \(Y\) with \(\eta=m(\tau(u))|Y-X(u)|\) and \(\eta e^{2\Phi(T)}\le\min(b,1/4)\), replace \(X\) by
\[
 Z(s)=Y-X(u)+X(s)+2\eta\int_s^u e^{2\Phi(\tau(w))}X'(w)\,dw .
\]
It ends at \(Y\), stays timelike at unchanged times and satisfies \(m(\tau(s))|Z-X|\le\eta e^{2\Phi(\tau(s))}\). The construction varies continuously with cut time and target after rescaling to unit time.

## Why it works

**CHECKED** The weight increases along the path and \(m|X'|\le-(\Phi\circ\tau)'\). Integration bounds the displacement by the displayed amount because \(e^{2\Phi(\tau(u))}\ge1\). With \(a=2\eta e^{2\Phi(\tau(s))}\), \(Z'=(1-a)X'\). The metric loss is paid by \((1-a)^2(1+a/2)=1-3a/2+a^3/2\le1\).

## Limits

The initial point can move. At \(\delta=0\) the weight integral diverges. The paper reports Lean verification of its larger argument. I did not replay that development or audit its metric definitions.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No direct use for the Euclidean pressure estimate.
- **ARGUED** Strong cosmic censorship at continuous regularity. Test first for a uniform multiplicative spatial comparison in an oscillating Kasner frame. Open.
