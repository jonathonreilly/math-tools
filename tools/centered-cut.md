---
name: Minimax affine allocation of a binary quadratic cut
does: Decouple binary blocks with minimum residual oscillation among affine allocations and a sharp half-weight penalty.
use_when: A cut is charged its full absolute weight even though linear biases can still be modified.
kind: comparison
field: Discrete optimization
status: proved
checked: CHECKED by the reader, the symmetry argument, sharp case and boundary stability.
source: https://arxiv.org/pdf/2612.40045 §§2.2–2.3, pp. 6–8 and Appendices A–B, pp. 26–27
found: 2026-12-26
---

## Statement

**PROVED** On $\{0,1\}^n$ minimize a sum of arbitrary within-block terms plus $C(x)=\sum_{\rm cut}J_{ij}x_ix_j$ over unordered cross-block pairs. Put $W=\sum_{\rm cut}|J_{ij}|$. Among affine $L$, $L_c=\sum J_{ij}(x_i+x_j)/2$ minimizes $\operatorname{osc}(C-L)$ (maximum minus minimum), with optimum at most $W/2$. If the separated problems including $L_c$ are solved within expected additive errors $\epsilon_s$, the concatenated objective has expected excess at most $\sum_s\epsilon_s+\operatorname{osc}(C-L_c)$.

## Why it works

**CHECKED** Write $z=x-1/2$. The centered residual is $\sum J_{ij}z_i z_j$ plus a constant. Averaging any other residual at $z,-z$ removes its odd part and cannot enlarge its range. One edge attains the bound. Compare the surrogate at the output and the true optimizer, paying the residual range once. For a block with incident weight $B$, any fixed exterior changes the centered block objective by a term of range at most $B/2$. Thus an isolated minimizer with second-best margin $>B/2$ survives every exterior.

## Limits

The margin and solver errors must be for the modified objectives. Nonlinear block corrections are outside the minimax claim. I did not verify hardware experiments.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — **CHECKED** For one SU(2) plaquette split into two freely varying factors, the four center choices give the sign product. Alternating the four entries annihilates even arbitrary one-side corrections and forces residual range at least $2\beta$, attained without correction. The proposed uniform saving fails already on this cut.
