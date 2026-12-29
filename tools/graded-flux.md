---
name: Positive interpolation for nonlinear fermionic jumps
does: Decide existence of stationary local noise by two small positive Gram matrices.
use_when: A product state in momentum space must be fixed by jumps localized in real space.
kind: rigidity
field: Fermionic open systems
status: proved
checked: CHECKED by Codex on the block cancellation, wraparound phases and reverse construction. The spin determinant certificates were not replayed.
source: https://hexagonmath.org/2612.07497v1 section on fermionic feasibility, same-support theorem. See also https://hexagonmath.org/2612.07511v1 exact nonlinear obstruction and https://hexagonmath.org/2612.07505v1 same-patch appendix · [TeX 03](../work/03.txt) line 801 · [TeX 11](../work/11.txt) line 338
found: 2026-12-27
---

## Statement

PROVED. Let \(c_x\) satisfy the canonical anticommutation relations on an \(N\)-cycle. In modes \(a_k=N^{-1/2}\sum_x e^{-ikx}c_x,\ k=2\pi m/N\), take an independent occupation state with \(0<f_k<1\). There is a stationary Lindblad generator with at least one nonscalar jump, each in a cyclic interval algebra of length at most \(1\le r\le N\), and arbitrary Hermitian Hamiltonian, iff there are \(r\times r\) positive semidefinite \(G_A,G_B\) of combined trace one with
\[
(1-f_k)A(k)=f_k B(k),\qquad (A,B)=z^*(G_A,G_B)z,\quad z_s=e^{iks},\ 0\le s<r.
\]
Linear translated gain and loss jumps then suffice with zero Hamiltonian.

## Why it works

Split each jump \(V\) into parity pieces \(V_p\). Put \(u_x=c_xV_p-(-1)^pV_pc_x\), \(w_x=c_x^\dagger V_p-(-1)^pV_pc_x^\dagger\). These vanish off the patch. Sum the target mean squares of their local Fourier sums with signs \(-,+\), respectively, dividing by \(N\), to form \(A,B\) before normalization. CHECKED. In the selected mode's empty/filled basis the actual current is lower-left block norm squared times \(1-f\) minus upper-right norm squared times \(f\), in the complementary product state. The extra diagonal differences in the graded squares have the same norm and opposite weights \(f(1-f)\). Evenness kills parity cross terms and the coherent current vanishes. Unwrap each patch separately, since a cyclic shift is a common phase at the nodes. Faithfulness and contraction of each nonempty Majorana monomial rule out zero total trace.

Conversely factor the Grams into squares \(|\sum u_s e^{iks}|^2\) and likewise with \(v\). Translate each \(\sum\bar u_s c_s^\dagger,\sum v_s c_s\). Fourier mixing gives independent mode dissipators in balance.

## Limits

Positivity on the grid alone is insufficient for this factorization. No uniqueness, relaxation, or equivalence with ordinary spin intervals follows. The three-charge spin argument in the first source is separate.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. Try a positive current form for an auxiliary sampler only. Correlations between mode occupation and the complement destroy the cancellation. No such product decomposition is established for Wilson fields.
