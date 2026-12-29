---
name: "Conic descent by constant units and residue tests"
does: "Force every soluble integral plane equation of degree at most two over a function ring to have an integer point."
use_when: "A nonnormal ring has few units after quadratic scalar extension but many nonconstant functions."
kind: rigidity
field: "Diophantine geometry"
status: proved
checked: "CHECKED by Codex. Checked the prime-power descent and the separate split and parabolic cases."
source: "https://hexagonmath.org/2612.07420v1 §3, parabola and torus lemmas and proof of the least degree theorem"
found: 2026-12-28
---

## Statement

**PROVED** for the paper's rings with odd construction prime. **CHECKED** sufficient hypotheses extracted from the proof. Suppose \(\mathbb Z\subset A\subset B=\mathbb Z[S,1/F]\) for a nonzero primitive polynomial \(F\), and for every number field \(E\) of degree at most two the only units of \(E\otimes_\mathbb Z A\subset E(S)\) are \(E^\times\). For \(G\in\mathbb Z[x,y]\) of total degree at most 2, \(G=0\) has an \(A\)-point iff it has a \(\mathbb Z\)-point.

## Why it works

**CHECKED.** Primitivity gives \(B\cap\mathbb Q=\mathbb Z\) by content. A rational line uses divisibility by the coefficient gcd. Conjugate distinct lines force a rational intersection or have none. For a geometrically integral conic of rank-two quadratic part, completing the square and splitting gives \(uv=c\ne0\) with independent affine coordinates over an extension of degree at most two. Both must be constant.

For rank one, take one integral linear form \(t\) as parameter. Solving for the transverse coordinate gives \(x=h_1(t)/M,\ y=h_2(t)/M\) with integral polynomials and integer \(M>0\). A simultaneous root modulo \(M\) in \(B\) gives an integer root modulo \(M\). Indeed, for each \(\ell^r\Vert M\), if all coefficients vanish modulo \(\ell\) divide out \(\ell\). Otherwise the parameter modulo \(\ell\) is algebraic in \(\mathbb F_\ell(S)\), hence constant. Lift to \(a\), substitute \(a+\ell Z\), divide the equations by \(\ell\), and induct. Combine by CRT.

## Limits

In the paper the inverted factors remain irreducible over quadratic fields because their degrees are odd prime powers. The vanishing linear jet then forces all unit exponents to vanish. This reasoning needs that splitting restriction. It does not assert all solutions of parabolas are constant. No check of the full decision algorithm.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No use seen. The obstruction is arithmetic.

- **Hilbert's tenth problem over the rationals (2026-12-28)** This gives a control case for function-ring models. The reduction cannot run in a field where the modulus is invertible.
