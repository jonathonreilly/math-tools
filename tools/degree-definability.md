---
name: Uniform map degree as a definability test
does: Turns first-order definability of point existence over a curve function field into a uniform bound on morphism degree.
use_when: Existence has finite witnesses of unbounded apparent complexity as the ground field varies.
kind: logic
field: Arithmetic geometry
status: proved
checked: Codex checked the compactness and ultraproduct implications
source: https://hexagonmath.org/2612.05860v1 Propositions 2.1–2.2 and §6.1, pp. 3–4, 10–11
found: 2026-12-22
---

## Statement

PROVED · Fix a smooth projective geometrically integral curve \(V/\mathbb Q\), a projective scheme \(W/\mathbb Q\) with a very ample \(H\). On fields \(F\supset\mathbb Q\), \(W(F(V))\ne\varnothing\) is first-order definable in the field language iff some \(D\) works for every positive instance to give a morphism \(f:V_F\to W_F\) with \(\deg f^*H\le D\). Constants are allowed. The same boundedness argument works relative to an elementary class.

## Why it works

CITED · Properness extends the generic point map over the smooth curve. Graphs in \(V\times W\) of bounded pullback degree have finitely many Hilbert polynomials by the curve degree formula. The schemes of maps for them are of finite type, so rational point existence is a finite disjunction of affine polynomial tests.

CHECKED · If no bound works, choose fields with minima tending to infinity. A nonprincipal ultraproduct fails every fixed degree test by Łoś, hence fails existence despite all factors satisfying it. Conversely a bound gives one finite test. In the source a translation twist restricts map multipliers to odd integers, and forced kernel primes make even the least degree diverge.

## Limits

One needs **minimum** degrees tending to infinity. High-degree self-compositions prove nothing. Number fields alone are not closed under these ultraproducts. I did not audit the arithmetic construction or the separate existential obstruction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. Failure of a cutoff-independent proof-size bound is not failure of a uniform physical gap.
