---
name: Two unequal covers for sharp Hölder exponents
does: Realize any rational exponent in (0,1] as the stability power of scalar extension constraints.
use_when: Adding a disjoint piece nearly multiplies a quantity by the same scalar on different paths.
kind: construction
field: Identification and stability
status: proved
checked: Codex checked both telescoping paths and every type of move in the extremizer.
source: https://hexagonmath.org/2612.09442v2 §§5–6 scalar constraints and two-cover construction
found: 2026-12-29
---

## Statement

**PROVED.** Fix integers \(1\le p\le q\). Take a q by q+1 grid G, disjoint from a block B containing p ordinary sites and one star. Put \(I=G\cup B\). Allowed pieces are full rows, full columns, B and ordinary singletons in B. For \(0<h\le1\), real \(|\tau|,|f_U|\le1\) for every subset of I, impose
\[
 |f_{U\cup J}-\tau f_U|\le h
\]
for every allowed J disjoint from U. The maximum of \(|\tau f_\varnothing-f_I|\) over τ and f is comparable to \(h^{p/q}\) with constants depending only on p,q.

## Why it works

**CHECKED.** Adding G to the star by rows and by columns forces \(|\tau|^q a\le(2q+1)h\), \(a=|1-\tau||f_{\{*\}}|\le2\). Building B in two ways and then adding G bounds the objective by \(q|\tau|^p a+(1+p+q)h\). Interpolate the two bounds on a.

For equality in order put \(\tau=h^{1/q}\). On G use g=1 at the empty set, \(\tau^j\) on proper nonempty unions of j parallel lines and zero elsewhere. Only the last line incurs error, at most h. A proper union containing a line has that orientation. Multiply \(g(U\cap G)\) by \(\tau^{b(U)+(p-1)1_{\{*\notin U\}}}\), where b counts ordinary B sites present. Either B move increments the exponent by one. The objective is \(\tau^p\).

## Limits

A common scalar is essential. Replacing it by powers determined by piece volumes can make the paths identical. The statistical embedding is separate and was not checked here.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Failed as a bare volume argument. With a per-site multiplier t, a row gains \(t^{q+1}\) and a column \(t^q\). Both products equal \(t^{q(q+1)}\). A genuinely size-independent defect would have to be exhibited first.
