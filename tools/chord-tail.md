---
name: Endpoint domination for tails of tilted chords
does: Bound a one-sided volume tail and every positive absolute moment by the projected endpoints and central half-height.
use_when: A symmetric convex body has tilted fibers and a bound by the full maximal chord loses a factor two.
kind: bound
field: Convex geometry
status: proved
checked: CHECKED by hand the planar crossing estimate and the level-count identity.
source: https://hexagonmath.org/2612.09466v1 Lemma 4, pp. 3–4
found: 2026-12-29
---

## Statement

PROVED. Let \(C\) be an origin-symmetric convex body in \(\mathbb R^k\times\mathbb R,\ k\ge1\), with projection \(D\), fibers \([g(x),f(x)]\), \(g(x)=-f(-x)\), \(H=f(0)>0\). For almost every \(y\ge0\),
\[
 |C\cap\{s>y\}|\le H\int_D({\bf1}_{f>y}+{\bf1}_{g>y})\,dx .
\]
For \(\alpha>0\), \(\int_C |s|^\alpha < H\int_D(|f|^\alpha+|g|^\alpha)\).

## Why it works

CHECKED. On a line reflect to make a support \(f(r)\le H+cr,\ c\ge0\). Fibers wholly above \(y\) cost at most \(2H\). For the interval \([a,b]\) crossing \(y\), the mean of \(f\) must be at most \(H+y\). The support suffices if \(a+b\le0\). Otherwise \(-b<a<b\) and \(f(-b)\ge-y\). For \(y<H\), \(a<0\) and \(f(-a)>y\) by interpolation. For \(y>H\), \(a>0\) and \(f(-a)>-y\). Thus \(f(a)=y\) in both cases. The secant of slope \(d=(y-H)/a\) gives \(db\le H+y\). Below \(H\), \(c\le d\) and \(d(a+b)\le2y\). Above \(H\), the secant itself majorizes on the interval and the same last inequality holds.

PROVED. Project along the support slope at zero and the height axis. For section volume \(B(r,s)\) in the remaining directions, its positive superlevels are symmetric convex with central half-height at most \(H\). Integrating their endpoint counts gives \(2\sup_{s>y}B(r,s)-B(r,y)\), bounded by the original endpoint count since the supremum counts at most all fibers reaching above \(y\). Integrate tails by symmetry, using strictness within \(H\) of the maximum.

## Limits

Exceptional levels and the central symmetry matter. Comparing only lengths of individual tilted fibers loses the desired factor. No claim for a nonconvex level set.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Gauge configuration sublevels in ordinary angular coordinates lack the required global convexity.
