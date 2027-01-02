---
name: Residue family for a Fourier and shadow identity
does: Construct radial vectors solving a simultaneous Fourier identity with a freely chosen entire parameter.
use_when: Coefficient extraction has a Möbius symmetry and signs must be adjusted without breaking a dual equation.
kind: algebraic
field: Quantum error correction
status: proved
checked: CHECKED by Codex by the three residues, parity signs and decay at infinity
source: https://hexagonmath.org/2612.09478v1 §§2, 4 pp. 2–5, (4.2), Lemma 5
found: 2026-12-29
---

## Statement

PROVED. Let \(n=6m\) with m a positive integer. On words in \(\{0,1,2,3\}^n\) let U sum against the product of signs (−1 exactly for two distinct nonzero letters at a site, +1 otherwise), normalized by \(2^{-n}\). Let T multiply by \((-1)^{|x|}\) where weight counts nonzero sites, \(J=UTU\). For any entire B real on the real axis let
\[
 v(t)=\frac{(1+3t)^3}{t(1-t)^2},\quad
 H_{2j}=0,\qquad H_{2j+1}=[t^{m-j}]
 \frac{(1+3t)^2}{(1-t)^{2m+2}} B(v(t)).
\]
Use Laurent coefficients on \(0<|t|<1\), with H per word of each available weight. Then \(H=UH+JH\).

## Why it works

Take the residue at zero of \(s^{|x|}K(s)\,ds\) with \(K=(1+3s^2)^2 B(v(s^2))/(s(1-s^2))^{2m+2}\). The integrand is \(O(s^{-2})\) even at maximum weight since \(v(s^2)\to27\). The only finite singularities are 0 and ±1. Under \(\tau=(1-s)/(1+3s)\), \(v(\tau^2)=v(s^2)\) and the transformed differential acquires \(-((1+3s)/2)^n\). The one-site transform of \(s^{|x|}\) supplies precisely this factor without the minus and with s replaced by \(\tau\) in the word. Thus the residue at 1 is \(-UH\). Reflection gives \(TUH=-JH\) at −1 since \(J=TUT\) for even n and \(TH=-H\).

## Limits

Essential singularities are allowed. The identity alone imposes no positivity. For other lengths the source pads the test and contracts the extra variables with three related measures. I did not verify the computer-assisted contour signs or replay the Lean companion.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No use seen. A Wilson character transform would need a closed one-parameter family under the analogue of U and a common invariant rational function. The Pauli one-site identity supplies neither for SU(2).
