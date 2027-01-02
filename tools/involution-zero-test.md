---
name: A counter zero test by conjugate involutions
does: Distinguish the zeroth power from every positive power up to polynomial rank error.
use_when: A scalar counter would wrap in positive characteristic.
kind: algebraic
field: Matrix representations
status: proved
checked: Codex checked the odd-step and doubling recursions and the accumulated rank cost.
source: https://hexagonmath.org/2612.09425v1 §9 zero test, lines 1312–1381
found: 2026-12-29
---

## Statement

**PROVED.** Over a field of characteristic different from two let A,B be involutions and L,R,V invertible square matrices of the same size. Write \(A_n=L^n A L^{-n}\) and \([X,Y]=XY-YX\). Require residual rank ≤η in each of the relations
\[
 AB=-BA,\ [A_1,B]=0,\ [R,L^2]=[R,B]=0,\ RA_1R^{-1}=A_3,
 \quad VLV^{-1}=L^2,\ [V,A]=[V,B]=0.
\]
Then \(Z_n=(I-A_n B A_n B)/2\) differs from \(1_{\{n=0\}}I\) by rank at most \(20(n+1)^3\eta\) for every n≥0.

## Why it works

**CHECKED.** The n=0 case follows by anticommutation. Let \(a_n=\mathrm{rank}[A_n,B]\). For odd n=2j+1 conjugate \(L^{2j}A_1 L^{-2j}\) by R, paying at most nη, and conjugate B at cost η. Thus \(a_{n+2}\le a_n+2(n+1)\eta\). Conjugating by V gives \(a_{2n}\le a_n+4(n+1)\eta\). From 1 reach the odd part by increments of two, then double. At most n steps of cost ≤ \(4(n+1)\eta\) suffice. For positive n multiply the commutator on the right by \(A_nB\) to recover the difference from I.

## Limits

The paper uses products of involutions and reversed relations in the surrounding presentation. The forward inequalities above suffice for this estimate. The bound can exceed the ambient dimension. It does not establish existence of an exact finite model for all counter values.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen. These are rank relations on freely chosen operators and provide no uniform control of gauge-invariant low modes.
