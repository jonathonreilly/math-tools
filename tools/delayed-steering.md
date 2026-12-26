---
name: Delayed steering with two vanishing moments
does: Track a noisy acceleration by a smooth past average with position error independent of elapsed time.
use_when: A comparison solution needs smooth forcing and integrating the tracking error twice gives secular growth.
kind: bound
field: General relativity
status: proved
checked: Codex integrated the error kernel twice and checked the scaling.
source: https://hexagonmath.org/2612.08236v1 §8, The steered path, displays PP and fb in source
found: 2026-12-26
---

## Statement

PROVED (noise part of the steering estimate). Fix $\nu>0$, $\phi\in C_c^\infty((1/4,1))$ with $\int\phi=1,\ \int r\phi(r)\,dr=0$. For $n\in L^p(0,T)$, $p=2,\infty$, extend by zero before time zero. Set $A n(t)=\int\phi(r)n(t-r/\nu)\,dr$. For $e''=n-An$ and $e(0)=e'(0)=0$,
$$\nu^2\|e\|_p+\nu\|e'\|_p+\|e''\|_p\le 3(1+\|\phi\|_1)\|n\|_p.$$
The steered term only needs data at least $1/(4\nu)$ old, with $\|(An)^{(j)}\|_p\le\nu^j\|\phi^{(j)}\|_1\|n\|_p$.

## Why it works

CHECKED. Put $K=\delta_0-\nu\phi(\nu t)dt$. Both $K*[t\mapsto1_{t>0}]$ and $K*[t\mapsto t_+]$ vanish after $1/\nu$, the latter by the first moment condition. Their $L^1$ norms are bounded by total variation times $1/\nu$ and $1/\nu^2$. Young's inequality gives the explicit constant. PROVED. The paper applies a separate, higher-order delayed average to the smooth model force. A tide of size $D^{-3}$ then feeds back with cost $O(D^{-3}\nu^{-2})$.

## Limits

ARGUED. A positive averaging density cannot have these moments. Additional unfiltered acceleration errors still cost up to $T^2/2$ in supremum norm. I did not verify closure of the wave estimates, flux asymptotics or replacement of the artificial bodies by objects with matter clouds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no immediate application. A signed filter on scale indices lacks a demonstrated second-primitive relation to the physical pressure defect.
- Vacuum binary inspiral (2026-12-26) — open. The path correction is a candidate for tracking modulation parameters. The source requires additional matter.
