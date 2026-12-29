---
name: A trace formula for coupled fixed-point observables
does: Evaluates the sum of two local weights at a matched solution as a trace of separate response operators.
use_when: Two response maps feed one another and coefficients of the observable are needed by source degree.
kind: algebraic
field: Perturbative gravitation
status: conditional
checked: CHECKED by Codex for formal near-zero response maps using finite-degree trace invariance. The all-order gravity matching is not verified.
source: https://arxiv.org/pdf/2612.41258 Methods 2, pp. 7–8, Supplementary Note 2(k), p. 18, (S6)
found: 2026-12-26
---

## Statement

ARGUED in the paper by residue cancellation. CHECKED here with explicit sufficient hypotheses. Over a characteristic-zero field take formal \(n\)-variable maps \(F_x,F_y\) and scalar weights \(e_x,e_y\), with coefficients in formal source variables \(x,y\). Require all components of \(F_x\) and \(e_x\) divisible by \(x\), and likewise for \(y\). Use one copy of the state coordinates at each end. Let \(b=F_x(a),\ a=F_y(b)\), uniquely solvable with zero constant terms by source-degree iteration.

On formal differential forms in the state variables only let \(R_z\) denote substitution by \(F_z\) with pullback of differentials, \(M_z\) multiplication by \(e_z\), and \(\Pi=(-1)^k\) on degree \(k\). Then
\[
 e_x(a)+e_y(b)=\operatorname{Tr}\left[
 \begin{pmatrix}0&R_x\\ \Pi M_xR_x&0\end{pmatrix}
 \begin{pmatrix}0&R_y\\ \Pi M_yR_y&0\end{pmatrix}\right].
\]
Replacing upper-right entries by \(R_z-R_0\), with \(R_0\) evaluation at the zero state, subtracts \(e_x(0)+e_y(0)\). Thus that version extracts the interaction.

## Why it works

CHECKED. Modulo source degrees greater than \(m\), each pullback kills monomials of state degree greater than \(m\). Trace is the finite sum of diagonal coefficients, also for forms. For a composite \(F\) with fixed point \(a\), translate coordinates by \(a\). This preserves trace coefficientwise. Indeed translation and its inverse lower monomial degree by at most \(m\) at source order \(m\), so the cyclic interchange with the finite-column pullback involves only finitely many terms. At the translated origin the homogeneous diagonal blocks for a weighted pullback on \(k\)-forms are the weight at \(a\) times the symmetric powers of \(DF(a)^*\) tensored with \(\wedge^k DF(a)^*\). The sum of symmetric traces is \(1/\det(I-DF(a))\), canceled by the alternating exterior traces. Apply this to both diagonal blocks, using \(R_x M_y=M_{e_y\circ F_x}R_x\). Evaluation at zero contributes only the degree-zero diagonal.

## Limits

The paper uses finite response truncations and a zero-source subtraction. The hypotheses here make the trace argument self-contained and narrower. Divisibility, or another filtration justifying cyclicity and unique matching, must be checked for a new representation. No analytic convergence follows. For an identity map even the scalar diagonal sum diverges.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED untested as a formal check of two-block matching. It would require a closed deterministic boundary response. Compare two ways of gluing across the first loop and look for an independent connected boundary cumulant missing from the response. A nonzero mismatch kills closure. Alternating traces also lose the positivity of the original partition function.
