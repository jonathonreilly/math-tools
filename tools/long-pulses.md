---
name: Long weak pulses for terminal jet matching
does: Matches finitely many terminal derivatives while making quadratic backreaction small and phase current exactly zero.
use_when: A rescaled endpoint system limits to a triangular chain of integrators with a smooth parameter dependence.
kind: construction
field: Characteristic gluing
status: proved
checked: CHECKED by Codex for moment invertibility, scaling and the rescaled limiting system
source: https://arxiv.org/pdf/2612.41294#page=14 (§§4.2.2–4.2.5, pp. 14–19 and Lemma A.2 p. 20)
found: 2026-12-26
---

## Statement

**PROVED (rescaled matching step).** Fix $n\ge1$, nonzero complex $c_0,\ldots,c_{n-1}$ and $b\in\mathbb C$. Choose nonnegative smooth unit-integral bumps $f_k$ supported in disjoint subintervals of $(0,1)$, $1\le k\le n$. Put $g_\alpha=\sum\alpha_k f_k$. The chain $J_0=g_\alpha$, $J_{j+1}'=c_j J_j$, $J_1(0)=b$, $J_j(0)=0$ for $2\le j\le n$ admits unique coefficients making $J_1(1),\ldots,J_n(1)$ zero. Any real $C^1$ endpoint map of $(L^{-1},\alpha)$ near the limiting root equalling this endpoint vector at $L^{-1}=0$ has a nearby zero for all large $L$.

Use the actual pulse $L^{-1}g_\alpha((V-1)/L)$ on $[1,1+L]$. Its integral is $\sum\alpha_k$, its integrated derivative energy is $L^{-3}\|g_\alpha'\|_2^2$, and its imaginary phase current vanishes identically.

## Why it works

**CHECKED.** Repeated integration gives the $j$th terminal value as $\prod_{k=1}^{j-1}c_k/(j-1)!$ times $b+c_0\sum_k M_{jk}\alpha_k$, with $M_{jk}=\int_0^1(1-t)^{j-1} f_k(t)dt$. A real left null vector would give a polynomial of degree below $n$ with one root in every support interval. Thus $M$ is invertible also over $\mathbb C$. Use the real implicit function theorem. Each pulse has fixed phase on its own support, eliminating the current. In rescaled time the forcing of the radius $x_{tt}=-L^{-2}x|g'|^2$ has size $O(L^{-2})$ for bounded coefficients and bounded $x$.

## Limits

The constants depend on the moment matrix and $n$. The smooth extension of the endpoint map needs proof in each problem. I did not check all transverse field differentiations establishing it in the paper.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. The Wilson target fixes its action and admits no such independent pulse controls.
