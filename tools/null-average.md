---
name: Compact null sampling of a spectral threshold
does: Read a mass edge from optimized energy-density variances with compact sampling.
use_when: The energy-density spectral measure is a positive superposition of relativistic shells.
kind: bound
field: Mathematical physics
status: proved
checked: none
source: [Null averages](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/null-averages.tex) §§1–2, main theorem and slit lemma [2026-12-19 L465](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L465)
found: 2026-12-19
---

## Statement

Assume centered field $B$ has spectral measure $d\lambda(\sigma)|p|^4d^3p/((2\pi)^3 2E)$, $E=\sqrt{\sigma+|p|^2}$, $\lambda$ nonzero positive on $[0,\infty)$ locally finite with polynomial growth. Fix smooth compact $h\ge0$ on $\mathbb R^2$ of integral one with $|\hat h(\xi)|\ge e^{-C\log^2(2+|\xi|)}$ using Fourier phase $ix\cdot\xi$. Minimize vacuum variance of $\int F(u,v)h(z)B(Tu+v,Tu-v,z)\,du\,dv\,d^2z$ over real smooth unit-integral $F$ compactly supported inside the unit disk. For the infimum $V(T)$, with or without $F\ge0$, $-\log V(T)/(2\sqrt{2T})\to\inf_{\operatorname{supp}\lambda}\sqrt\sigma$.

## Why it works

In null coordinates $U=T(E-p_1),V=E+p_1$ the shell lies above $UV=T\sigma$. Along rays the Fourier transform $f$ of a real unit-mass measure on $[-1,1]$ satisfies $\int_0^\infty\log|f(a\sqrt{1+q^2})|\,2dq/(\pi(1+q^2))\ge-a$. Apply the strip submean inequality to $f(a\sin z)e^{-a\cos z}$. Positive Kaiser–Bessel profiles give the upper construction.

## Limits

A fixed test need not achieve the infimum. Sparse weight at the edge can alter prefactors. The edge belongs to this spectral measure.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Matching a stress field to Wilson limits, an actual variance upper estimate and a charge law seeing the whole vacuum complement are separate requirements.
