---
name: Barnes–Wall descent by a quadratic sign vector
does: Subtract a minimum vector with an explicit bound on the remaining squared norm.
use_when: A tensor lattice has parity-preserving Fourier symmetries and a sparse residue code.
kind: algebraic
field: Geometry of numbers
status: proved
checked: Codex checked the sign-vector membership by expansion and the residual inequality.
source: https://hexagonmath.org/2612.09443v1 §2 odd-coordinate lemma and descent proposition, §4 three-summand lemma
found: 2026-12-29
---

## Statement

**PROVED.** For m ≥ 4 put \(n=2^m\), \(y_S(v)=\prod_{i\in S}(1-v_i)\) on binary m-tuples and \(R=\sum_S\mathbb Z\,2^{\lceil |S|/2\rceil}y_S\). For any scale c>0 put \(D=c^2n\). If \(x\in cR\) and \(D<\|x\|^2<2D\), one can find a minimum vector u with
\[
 0<\|x-u\|^2\le 2(\|x\|^2-D)<\|x\|^2.
\]
**CITED.** The minima of R and the corresponding floor-exponent lattice Q are n and n/2.

## Why it works

The vector x/c is outside 2Q, so some even-cardinality basis coefficient is odd. Apply the normalized two-point Hadamard in those positions. It toggles the index set by symmetric difference since the tensor rows \((\sqrt2,0),(1,1)\) interchange and parity stays fixed. The transformed b is odd everywhere. Choose signs s congruent to b mod 4.

**CHECKED.** The polynomial \((b-1)/2\bmod 2\) has degree at most two in the complemented bits. Its sign vector is a product of factors \(1-2y_T\), \(|T|\le2\). Each term using j factors has support monomial of degree ≤2j and coefficient divisible by \(2^j\), hence s belongs to R directly. Every entry of b+s has magnitude ≥2. The parallelogram identity gives the bound after undoing the transform and scaling.

## Limits

At 2D descent need not be strict. Counting requires a separate argument. In unit normalization a pair \(e_0-\mathbf1_W/4\) on a binary four-space W can split as \(e_0-\mathbf1_P/2\) and \(\mathbf1_P/2-\mathbf1_W/4\) on any plane P through zero. A set of positive entries of density >1/2 excluding zero contains p,r,p+r by intersecting it with its p-translate. This selects a split cancelling the third summand. The minimal-vector classification was not rederived.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No current use. The Walsh symmetry would have to preserve the action or give a controlled ratio through refinement. The integer congruence argument supplies neither for SU(2).
