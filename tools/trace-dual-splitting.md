---
name: Spectral denominators from the trace dual
does: Bounds denominators of every eigenspace projector by a single lattice pairing.
use_when: Eigenvalue differences are nonunits and ordinary interpolation loses many powers of a prime.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex — checked the order inclusions and the repeated eigenvalue case
source: https://hexagonmath.org/2612.08338v1 §6, trace-dual lemma in the middle intersection test
found: 2026-12-26
---

## Statement

PROVED. Let \(L\) be finite free over \(\mathbb Z_\ell\), and let \(F\) be an endomorphism of \(L\) diagonalizable over a finite extension of \(\mathbb Q_\ell\). Use the integers of that extension to extend the lattice. Let \(C\) be its commuting endomorphisms over \(\mathbb Z_\ell\), and \(C^\#\) the dual inside \(C\otimes\mathbb Q_\ell\) for \(\operatorname{tr}(XY)\). If \(\ell^a C^\#\subset C\) for an integer \(a\ge0\), then every projector to a distinct eigenvalue preserves the extended lattice after multiplication by \(\ell^a\). At \(a=0\) the lattice splits. The least such \(a\) is the largest elementary-divisor valuation of the trace matrix.

## Why it works

CHECKED. Over splitting integers \(\mathcal O\), let \(L_i\) be the intersection of \(L_{\mathcal O}\) with eigenspace \(i\). Each commutant element preserves every \(L_i\). Conversely every tuple in \(\prod_i\operatorname{End}(L_i)\) pairs integrally with that commutant since the trace is the sum of the block traces. Flat base change preserves the kernel defining \(C\) and the dual of its perfect rational pairing. Thus the entire product lies between the extended order and its dual. Take a coordinate identity, including the entire block for repeated eigenvalues.

## Limits

ARGUED. Need the integral commutant and a nondegenerate rational pairing. A Jordan block does not meet the hypothesis. I did not verify the geometric computation of the trace lattice.

## Tried on

- Integral Tate conjecture (2026-12-26) — PROVED application in §6. Perfect middle intersection data can split eigenspaces before factoring fixed tensor words.
- Yang–Mills (2026-12-26) — ARGUED. No direct use. Identical integral lattices allow arbitrary real spectral spacings.
