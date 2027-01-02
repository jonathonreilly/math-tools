---
name: Maximizing a Ward-normalized share of a correlator
does: Combine two competing bootstrap objectives in one linear optimization at fixed external dimension.
use_when: A Ward identity fixes a positive contribution inversely proportional to a normalization constant.
kind: bound
field: Numerical conformal bootstrap
status: tested-only
checked: Codex checked the finite fractional transformation and boundary caveat. No numerical scan replayed.
source: https://arxiv.org/pdf/2612.37258 §2 (9)–(14) and Appendix A, PDF pp. 5–6 and 12
found: 2026-12-29
---

## Statement

CHECKED algebra. Fix $\Delta>0$, crossing equations $Ap=b$ and $p\ge0$ on a finite block list. Let $g=1+G^Tp$ with $G\ge0$ at the symmetric point and a distinguished stress coefficient $p_T=\kappa\Delta^2/C_T$, $\kappa>0$. Maximizing $p_T G_T/(\Delta^2g)$ amounts to maximizing $y_T G_T/\Delta^2$ subject to
\[
 Ay=bt,\quad t+G^Ty=1,\quad y\ge0,\quad t>0.
\]
CITED · The paper tests the hypothesis that maximizing this joint objective over dimensions selects the Ising solution. There is no theorem of selection here.

## Why it works

Set $t=1/g$, $y=tp$. The inverse is $p=y/t$. The objective is proportional to $1/(C_T g)$, so the two benefits have to occur in one feasible solution. The paper also tests a higher-point version with a positive matrix in the comb channel. The change of variables itself is the cited Charnes–Cooper transformation.

## Limits

A solver permits $t=0$ unless explicitly excluded. A maximizing ray then need not correspond to any finite optimum. Verify the returned $t$ and residuals. Finite derivative order, spin and dimension grids and floating point do not certify the continuum extremum. The two-dimensional vacuum-block scan has its own central-charge dependence.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct IR application. A UV Ward test would need a physical identity fixing the distinguished coefficient and a certified normalization in the same state. If changing the operator basis changes the alleged selector, discard it.
- Uniqueness of the three-dimensional Ising bootstrap solution (2026-12-29) · ARGUED. Search for a continuous-spectrum dual functional and bound the objective away from the candidate dimension. Untested.
