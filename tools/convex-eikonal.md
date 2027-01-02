---
name: Convex sublevels by linewise minima
does: Build a planar eikonal subsolution with a sharp perimeter budget from the variation below a threshold.
use_when: A distance test needs both a pointwise gradient cap and convex level sets.
kind: construction
field: Geometric analysis
status: proved
checked: CHECKED the half-circle factor and the two passages through each line minimum by hand.
source: https://arxiv.org/pdf/2612.37158v1 §6, Definition 6.1 and Lemma 6.2, pp. 46–52
found: 2026-12-28
---

## Statement

PROVED. Suppose $\nu:\mathbb R^2\to[0,\infty)$ is bounded and locally Lipschitz, has finitely many zeros including $z$, and is bounded away from zero outside a ball. For $|\omega|=1$ let $m_\omega(p)$ be the infimum of $\nu$ on $(x-z)\cdot\omega=p$ and $L_\omega(s)=\int_0^s m_\omega(p)\,dp$ for $s\ge0$. Then
$$d(x)=\sup_\omega L_\omega(((x-z)\cdot\omega)_+)$$
is Lipschitz, vanishes only at $z$, and $|\nabla d|\le\nu$ almost everywhere. For $\eta>0$, $K_\eta=\{d\le\eta\}$ is a compact convex body and, whenever $h>0$ and $\{\nu<h\}$ is bounded,
$$h\,\mathrm{Per}(K_\eta)\le 2\pi\eta+\int_{\nu<h}|\nabla\nu|.$$


## Why it works

CHECKED. Each projected primitive changes along a segment by at most the integral of $\nu$ along it. Each is strictly increasing in the positive projection since at most finitely many lines meet zeros. The half-plane bounds give support at most $R_\omega=L_\omega^{-1}(\eta)$ and CITED Cauchy's formula bounds perimeter by $\int R_\omega\,d\omega$. The excess $hR_\omega-\eta$ is bounded by the integral over $p>0$ of $(h-m_\omega(p))_+$. Twice each deficit is paid by variation of $\min(h,\nu)$ along that line, down and back up. At a fixed point the allowed normals form a semicircle, where the integral of $|a\cdot\omega^\perp|$ is $2|a|$. These factors cancel.

## Limits

A long zero set can flatten the primitives. This two-dimensional perimeter constant uses arc length on the unit circle. I did not check the entire §7 radial comparison.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A planar section of a four-dimensional lattice does not control transverse fluctuations.
