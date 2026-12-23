---
name: Source and sink ordering with disjoint reversal losses
does: Save a fixed amount beyond the half-count bound by reversing one sink basin.
use_when: Eliminating shared variables gives losses in only one of two opposite orders.
kind: counting
field: Analytic number theory
status: proved
checked: Codex checked all three sink counts including the odd-order tie.
source: Hexagon 2612.05906v1 [§5, Lemmas 5.1–5.3, pp. 8–9](https://hexagonmath.org/pdf/2612.05906v1#page=8)
found: 2026-12-22
---

## Statement

PROVED. On a connected simple graph with $k\ge6$ vertices set $m=\lfloor k/2\rfloor$. Orient edges forward in each total order $\pi$. For every order suppose $0\le L_i(\pi)\le1$, $L_i(\pi)L_i(\mathrm{rev}\,\pi)=0$, sinks have strictly positive loss and every nonsink has loss at most $1-\tau$, $0<\tau\le1$. Then some order has total loss at most $m-\tau$.

A source of reversal disjointness is a collection of nonnegative weighted subsets of size at least two. In each, assign twice its weight to the first vertex, once to intermediate vertices and zero to the last. Take losses $(s_i-c_i)_+$ for total assigned charge $c_i$ and thresholds $0\le s_i\le1$ no greater than total incident weight. The two charges sum to twice that weight. Sink conditions still need proof.

## Why it works

CHECKED. Grow a connected order, hence a unique source. If fewer than $m$ sinks, both directions have fewer than $m$ sinks and one has at most $m$ losses. If more than $m$, the reverse has at most $k-(m+1)\le m$ losses and just one sink. Either way at least one unit is absent or discounted.

At equality choose a sink $v$ and all vertices reaching only $v$ among sinks. Put this set first, internally reversed. Every crossing formerly pointed in. Each inside vertex had an incoming edge and now has an outgoing edge. Outside nonsinks keep a path to another sink. Thus there are $m-1$ sinks and at most two sources, one inside and at most the original one outside. Both directions now work since $m\ge3$.

## Limits

The loss assumptions must survive reordering. The paper proves connectivity via a lower bound across every cut of an indecomposable resonance, with discount $1/(2k^2)$. No uniform saving as $k$ grows follows. I did not check its full prime-series truncation.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested. Try assigning each shared spin label to its first and last elimination sites. A local tensor whose multiplicity costs a full unit in both orders violates the first test. Even success for fixed cluster size leaves summation over sizes open.
