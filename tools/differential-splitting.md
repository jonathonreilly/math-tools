---
name: Extracting a second equation from small logarithmic derivatives
does: Converts a minimal zero sum into an independent linear relation over the joint constants.
use_when: The logarithmic derivatives belong to a differential subfield that omits at least one ratio.
kind: algebraic
field: Differential algebra and arithmetic random waves
status: proved
checked: CHECKED by Codex by proving independence after scalar extension and computing the rank of the coefficient rows.
source: https://hexagonmath.org/2612.08185v1, Section A homogeneous cover using all ratios, subsection Splitting the zero sum
found: 2026-12-26
---

## Statement

PROVED in the paper's ultraproduct setting, adapting a CITED separation argument of Zhang and Zhang. CHECKED the following algebraic form. Let \(K\) be a characteristic-zero field with a family of derivations, \(B\) their joint constant field, \(L\subset K\) a subfield stable under them, \(C=B\cap L\). Let \(1=z_1,z_2,\ldots,z_m\) be nonzero with \(\sum_i z_i=0\) and no nonempty proper subsum zero. Assume for every derivation \(\partial\) in the family that \(\partial z_i/z_i\in L\) for all \(i\), and at least one \(z_i\notin L\). Then there are \(c_i\in B\), not all equal, with \(\sum c_i z_i=0\).

## Why it works

CHECKED. A \(C\)-independent list in \(B\) stays independent over \(L\). Otherwise differentiate a shortest dependence after normalizing one coefficient to one. Each derived relation omits that coefficient, so all coefficients are joint constants.

For any minimal \(L\)-linear dependence \(\sum u_i z_i=0\), differentiating multiplies its terms by \(\partial u_i/u_i+\partial z_i/z_i\in L\). Uniqueness up to scale makes these factors equal. Hence the quotients of the terms are in \(B^\times\). Each minimal dependence is supported in one coset of \(B^\times L^\times\). Elimination of one coordinate at a time splits every relation by these cosets. Apply this to the original sum. Minimality of subsums and \(z_1=1\) force \(z_i=b_i v_i\) with \(b_i\in B^\times,\ v_i\in L^\times,\ b_1=v_1=1\).

Expand \(b_i=\sum_h a_{hi}\gamma_h\) in a \(C\)-basis of their span. It has dimension at least two or all \(z_i\) belong to \(L\). Independence over \(L\) gives \(\sum_i a_{hi} v_i=0\). The rows \((a_{hi}/b_i)_i\) therefore give relations over \(B\). Column rescaling preserves rank, so one row lies outside the line of constant rows.

## Limits

The hard input in the application is control of every logarithmic derivative, including the last ratios. The paper keeps the moving coefficients fixed across generic copies, charging shared primes once against the sum of the heights of all derivatives. That argument relies on a CITED height inequality. I did not independently verify it. With \(L=K\) the conclusion can fail for \(1,t,-1-t\) in a rational function field with the usual derivative.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct application. A differential equation for Wilson averages would have to put all logarithmic derivatives in a stable smaller field. Differentiating in the coupling adds plaquette insertions and no such closure has been shown.
