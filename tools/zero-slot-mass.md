---
name: Zero-slot test for finite mass
does: Turns a positive short-distance amplitude of a centred field into nonzero positive-energy spectral weight.
use_when: An axiomatization states convergence of correlators but leaves a field argument untyped as linear.
kind: logic
field: Axiomatic quantum field theory
status: proved
checked: Codex read the public declarations and checked the contradiction by hand. The paper reports Lean checks, not replayed here.
source: https://arxiv.org/pdf/2612.40437#page=5, III.1–III.3, IV.3 and V.2
found: 2026-12-25
---

## Statement

PROVED (Ohta, III.1 and III.3, sufficient form). Take a Wightman theory with joint momentum spectral measure in the closed forward cone, a unit vacuum spanning the translation-invariant subspace, fields faithful in their labels, and an injective linear map from the dimension-four fields into the labels. A field $\Theta$ is centred on every test function. Its selected Euclidean correlations vanish at strictly ordered times whenever one inserted field is zero. Suppose the two-point function at time-axis separation $r$ satisfies
\[
 \lim_{r\downarrow0}r^8\log^2(1/r)\,C(\Theta,\Theta;r)=c>0.
\]
Then $E(\{p:p^0>0\})\ne0$. Vanishing just for this two-point test at zero field suffices.

## Why it works

PROVED. A zero $\Theta$ contradicts the amplitude. If there is no positive energy, the cone forces all momentum to vanish. All vectors are invariant, so the space is one dimensional. Centring kills the entire operator there. Faithfulness and injectivity force $\Theta=0$.

## Limits

CITED. Tube holomorphy at fixed spatial positions, smooth imaginary-time values and a zero limiting test integral with a default of zero for nonintegrable inputs do not ensure boundary uniqueness for two insertions. No lower spectral bound follows from this argument. A nonzero field with a nonzero mean would also spoil the contradiction.

## Tried on

- Yang–Mills (2026-12-25) — Inspect the selected correlation at one zero argument before any estimate. CITED outcome, worked for the specific October submission by multilinearity (V.2). Whether the full public clauses force this by another argument is open. The next test is spectral weight in an arbitrarily small positive energy interval.
