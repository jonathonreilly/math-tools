---
name: Breaking a multiplication cycle at one basis column
does: Lift an approximate inverse of a leading block to a field-extension pencil with a rank loss of one block.
use_when: A costly wraparound dependency is the only obstruction to triangular substitution.
kind: algebraic
field: Linear computation
status: proved
checked: Reader reconstructed rank propagation with dependent right hand sides. Specialized finite geometry and recursive layout not checked.
source: https://arxiv.org/pdf/2612.40124v1 §6.2–6.3, equations (6.7)–(6.8) and following elimination, pp. 9–10
found: 2026-12-26
---

## Statement

PROVED. Let K=F(η) have finite degree s, η≠0. Let \(H_0,H_1,S\in F^{u\times u}\) and \(\mathrm{rank}_F(I-H_1S)=e\). The F-linear map \(H_1+\eta^{-1}H_0\) on Kᵘ has an F-linear approximate right inverse with residual rank ≤se+u. The same bound holds for the opposite residual. No invertibility of H₁ is assumed.

## Why it works

CHECKED. Use basis \(1,\eta,\ldots,\eta^{s-1}\). Replace multiplication by η⁻¹ by the backward shift sending the first vector to zero. The difference depends only on one input block. Solve from j=s−1 down to zero via \(x_j=S(b_j-H_0x_{j+1})\), starting with x_s=0. Each shifted residual belongs to the same e-dimensional space in its own coordinate regardless of previous errors. Restore the omitted column at rank cost ≤u. For square maps P,Q, P and Q identify the fixed spaces of QP and PQ, so their deviations from identity have equal rank. In the paper four components per pair of indices require just two recursive calls, giving inherited normalized rank coefficient 1/2.

## Limits

The loss is a dimension count over F. One cannot charge the same fixed error subspace after arbitrary subsequent maps without tracking its image. The simple shift alone does not produce the four-component decomposition.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen for the trace. A finite rank cost per scale permits all exceptional modes to be light.
