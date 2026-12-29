---
name: A Cauchy moment subtraction for a cubic remainder
does: Exploit the constant commutator with coordinate multiplication to bound a singular trilinear integral without losing a logarithm.
use_when: One Cauchy transform is singular near zero but its weighted version splits into a scalar and a smaller transform.
kind: bound
field: Dispersive PDE
status: proved
checked: CHECKED by the reader, the conjugations via an unphased identity and every local and exterior exponent.
source: https://arxiv.org/pdf/2612.40306 §6.3, Lemma 6.8 and Theorem 6.9, pp. 43–44
found: 2026-12-26
---

## Statement

**PROVED** (estimate isolated). Let $P$ be convolution with $1/(\pi k)$ on $\mathbb C$, $H=Pg$, $J=P(kg)$, $m=\pi^{-1}\int g$. Assume $g\in L^1\cap L^{4/3}$, $kg\in L^{4/3}$, $0<\delta<1$, $\ell>0$, and
\[
|g|\lesssim1/(|k|\ell)\quad (|k|<2\delta),\quad
\|H\|_4\lesssim\delta^{1/2}/\ell,\quad
|m|\lesssim\delta/\ell,\quad
\|J\|_4+\|Y\|_4\lesssim\delta^{3/2}/\ell.
\]
Assume $\|g/k\|_{4/3},\|g/k\|_2$ on $|k|\ge\delta$ are at most constant multiples of $\delta^{-1/2}/\ell,\delta^{-1}/\ell$ respectively. Then $\int|gYH|\lesssim\delta^2/\ell^3$. Also $kH-J=m$ exactly, so any pairing with that difference factors through one scalar.

## Why it works

**CHECKED** Split $k=(k-z)+z$ under the integral. On the exterior substitute $H=(m+J)/k$ and use Hölder with $(4/3,4)$ and $(2,4,4)$. Inside, $g$ restricted to the double disk has $L^{8/5}$ and $L^{4/3}$ norms $O(\delta^{1/4}/\ell)$ and $O(\delta^{1/2}/\ell)$. **CITED** Hardy–Littlewood–Sobolev maps these to $L^8,L^4$. The remaining transform is holomorphic on the double disk, so its inner supremum is bounded by $O(\delta^{-1/2})$ times its local $L^4$ norm. Thus $\|H\|_{8,\mathrm{inner}}\lesssim\delta^{1/4}/\ell$ and $(8/5,4,8)$ closes. The paper combines two reconstruction terms before estimating, leaving the square of the linear field at second order.

## Limits

The exterior estimates require control of the weighted transform, not merely $H$. I did not check the full reconstruction identity or time evolution.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use seen. A finite-rank commutator with an appropriate coordinate would be the first thing to verify for a proposed transfer kernel.
