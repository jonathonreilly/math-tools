---
name: Bethe convexity from fractional covers by frustrated squares
does: Prove a uniform Hessian lower bound by keeping the diagonal of a frustrated edge in each cycle.
use_when: Absolute interaction bounds fail but the local sign product is negative.
kind: bound
field: Ising models and belief propagation
status: proved
checked: Codex checked the Schur complement, the two scalar ranges and the weighted assembly by hand.
source: https://hexagonmath.org/2612.07532v1 §2, Theorem 2.1, pp. 4–6
found: 2026-12-27
---

## Statement

**PROVED** In a finite simple graph of maximum degree four take finite real Ising fields h and couplings J_e with 1/3 ≤ |tanh J_e| ≤ 1/2. Suppose four-cycles with negative coupling product carry nonnegative weights summing to one over cycles through each edge. At fixed vertex means m_i in (−1,1), minimize over consistent edge laws the Bethe functional
\[
 -h\cdot m-\sum_e (J_e E[σ_iσ_j]+H_e)+\sum_i(d_i-1)H_i
\]
with natural Shannon entropies. The minimized Hessian is ≥ μI for an absolute μ>0. The minimum is interior and the positive normalized belief-propagation fixed point is unique.

## Why it works

**PROVED** Scale the Hessian on both sides by diag(√v_i), v_i=1−m_i². The inverse covariance of the optimized pair gives I+Σ E_e, with 2E_e having diagonals A−1 and off-diagonal −sign(J_e)B. For absolute correlation r, A=(1+r²)/(1−r²), B=2r/(1−r²). Then A²−B²=1 and B/A=√(v_i v_j)/(c−sign(J_e)m_i m_j), c=(1+tanh²J_e)/(2|tanh J_e|). Consequently A≤5/3 and v_i,v_j≥9B²/16.

**CHECKED** In Q=I₄+2Σ_cycle E_e one cross term is nonnegative on the test vector. Delete just that term on edge b, retaining d=A_b−1. Take absolute values on the remaining path with negative off-diagonals. Eliminate its endpoints. For outer edges i=1,2 put U_i=(A_i+d)/(1+dA_i). The middle diagonals are A₀−1+1/U_i, and the determinant times U₁U₂ is 1−(A₀−1)(2U₁U₂−U₁−U₂). It suffices that U₁+U₂<3. Concavity bounds the sum by (s+2d)/(1+sd/2) ≤ s, s=A₁+A₂. When s≥3 the endpoint variances sum to at least L=9(s²−4)/32. Thus 1−A_b^{−2} ≥ (L−1)/(8/3−L/2)². At s=3 this exceeds 1−(19/20)² and at 22/7 it exceeds 1−(9/10)². Monotonicity gives d>1/19 then d>1/9 on the two pieces up to 10/3, beating (s−3)/(3s/2−2). Compactness gives uniform positivity. Half the weighted sum of Q plus diag(1−d_i/4) recovers the scaled Hessian.

## Limits

**ARGUED** Strong Bethe convexity does not ensure correct marginals or global convergence of iteration. I did not replay the interval basin proof or the patch certificate. Covers can open precisely the squares needed here.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, test only as a signed local estimate. Replace signs by parallel transports and test the lowest eigenvalue on a commuting flat patch. Identity holonomy permits all bad cross terms simultaneously, killing the pointwise version. A Wilson-weighted frequency estimate would be needed.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Controlled a moving covariant spectral projector under the squared actual response and allowed the color axis to depend on the sample. Outcome: PROVED (255)–(258). The low spectral tail has no volume prefactor. Estimating just the bottom eigenvalue would count too many distant bad boxes. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
