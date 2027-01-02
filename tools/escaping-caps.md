---
name: Escaping mass in logarithmic caps
does: Force a projected Sobolev test to have both infinite signs at fixed volume and finite perimeter.
use_when: A remote component can be made arbitrarily small in angle without reducing its volume.
kind: counterexample
field: Geometric measure theory
status: proved
checked: Assistant checked the volume, disjointness, Sobolev series and both signs
source: https://arxiv.org/pdf/2612.37001 Example 2.15 pp. 14–16
found: 2026-12-29
---

## Statement

PROVED. For the open unit ball \(E\subset\mathbb R^3\) there exist a finite-perimeter Borel set \(F\) of equal volume and \(f\in H^1(S^2)\) with \(\|\nabla f\|_2=1\) such that both positive and negative parts of \(f(x/|x|)(1_F-1_E)\) have infinite integral.

## Why it works

CHECKED. Use equatorial centers \(\theta_k\) at longitudes \(4\cdot2^{-k}\), \(k\ge1\). Caps of radii \(s_k=2^{-k}\) are disjoint since even the next center lies \(2s_k\) away. Let \(t_k=s_ke^{-k^8},\ r_k=1/(2k)\). Center a ball of radius \(r_k\) at \(\pi r_k\theta_k/(2t_k)\). Its radial image lies within \(t_k\) by \(\arcsin u\le\pi u/2\). These balls miss \(E\). Add them to \(E\) and remove a concentric ball of radius \((\sum r_k^3)^{1/3}<1\). Their areas sum finitely.

On cap \(k\), for angular distance \(r\), use \((-1)^k k^3\min(1,\log(s_k/r)/k^8)\) and zero off all caps. Squared gradient costs at most \(2\pi k^6/k^8\) per cap, and squared value integrates to \(O(k^6 4^{-k})\). Normalize once. Each added ball contributes the same absolute mass since \(k^3 r_k^3=1/8\). The removed ball contributes finitely by polar integration.

## Limits

ARGUED. The unbounded set has no first-moment control. The construction does not defeat bounded-domain projection estimates or Lipschitz tests on the sphere.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use on compact link space. It warns against pushing weak tests through projections with uncontrolled concentration.
