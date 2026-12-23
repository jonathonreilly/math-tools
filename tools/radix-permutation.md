---
name: Rounding residues as a convolution order
does: Turn evenly spaced rounded bit positions into a single twisted cyclic convolution by permuting coordinates.
use_when: A circular convolution has apparently irregular factors of two from nonintegral spacing.
kind: algebraic
field: Computer arithmetic
status: proved
checked: CHECKED by Codex using a direct carry identity and the noncoprime obstruction.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000002-fast-p521-p384/writeup/09-field-scalar.md#mixed-radix-representations-of-p-521 §9, Mixed radix representations, lines 160–187
found: 2026-12-22
---

## Statement

**PROVED** in 000002. Let \(N,L\ge1\) be relatively prime. In \(\mathbb Z/(2^N-1)\), represent a number by \(\sum_{0\le i<L}a_i2^{e_i}\), \(e_i=\lceil Ni/L\rceil\), with arbitrary integer coefficients. Put \(s_i=Le_i-Ni\), \(A_{s_i}=a_i\), likewise \(B\). The product is represented by \(c_i=C_{s_i}\), where
\[
 C_k=\sum_{s+t=k} A_sB_t+2\sum_{s+t=k+L} A_sB_t,\qquad 0\le s,t<L .
\]
These are ordinary polynomial products modulo \(T^L-2\), before normalization.

## Why it works

**CHECKED.** The nonnegative rounding residues are \(-Ni\bmod L\), a permutation. For \(h=(i+j)\bmod L\), subtract the definitions of \(s_i,s_j,s_h\) to get
\[
 e_i+e_j-e_h=N\lfloor(i+j)/L\rfloor+\lfloor(s_i+s_j)/L\rfloor .
\]
The first term vanishes in the exponent modulo the period. The second is exactly the crossing of the convolution boundary. This proof needs no division in the coefficient ring.

## Limits

If \(N=6,L=4\), the residues repeat \(0,2,0,2\). There is then no such reindexing. Even for coprime inputs the evaluation map need not be injective, carry propagation still follows bit positions and there is no automatic speed guarantee. No code or timing was checked.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use seen. An exact change of coefficient order gives no decay or multiplicity bound.
