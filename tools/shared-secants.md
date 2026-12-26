---
name: Common good sets for short secants
does: Recovers signed increments over sparse moving unions from approximate derivatives almost everywhere.
use_when: The interval lengths can be tiny relative to the displacements of both endpoints.
kind: local-to-global
field: Real analysis
status: proved
checked: Codex — checked shared intermediate point and the bound uniform in endpoint speed
source: https://hexagonmath.org/2612.08342v1 §3, secant lemma and sufficiency proof
found: 2026-12-26
---

## Statement

PROVED. Let \(F:[0,1]\to\mathbb R\) be continuous with finite measurable approximate derivative \(f\) a.e. This means that for each tolerance the fraction of increments with secant slope outside that tolerance about \(f(x)\) tends to zero in shrinking symmetric intervals. For almost every interior \(x\), every fixed \(N\) and \(\epsilon>0\), take a union of \(1\le n\le N\) disjoint positive-length intervals \((a_i,b_i)\subset[0,1]\), total length \(m\), and \(z\in[0,1]\). Then
\[
 A(r)=\frac{\sum_i[F(x+r(b_i-z))-F(x+r(a_i-z))]}{rm}
\]
differs from \(f(x)\) by more than \(\epsilon\) on a fraction \(o(1)\) of \(0<r<h\), uniformly over these choices as \(h\downarrow0\). Take the supremum **after** measuring bad radii.

## Why it works

PROVED. On compact sets covering almost all points make \(f\) continuous and the bad fractions uniformly small at each tolerance by Lusin and Egorov on dyadic radii. Passing to intermediate radii costs at most two. For two good endpoints \(u<v\), test both at radius \(v-u\). Choose one point between them good for both. Their secant is within the tolerance of a convex combination of their derivatives. This controls even a vanishingly short interval.

CHECKED. At a density point of such a compact set \(K\), each moving endpoint of speed \(s\ne0\) misses it on at most the fraction \(\sup_{0<t\le h}|[x-t,x+t]\setminus K|/t\) by setting \(t=h|s|\). A stationary endpoint costs zero. Multiply by \(2N\), then average the good slopes with weights \((b_i-a_i)/m\).

## Limits

ARGUED. At a prescribed exceptional point this argument loses its common set. Estimating endpoint errors from the centre alone costs \(2N/m\). I did not check the converse counterexample construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. High density in a continuous radius need not meet even one prescribed lattice side. Removing countably many radii already defeats that inference.
