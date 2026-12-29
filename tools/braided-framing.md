---
name: Absorbing prescribed framing by helical kinks
does: Realise any integral componentwise framing change by another closed braid with constant vertical framing.
use_when: Ordinary local twists violate positive angular speed or leave the class of diagrams accepted by a closure theorem.
kind: construction
field: Framed links
status: proved
checked: CHECKED by Codex for the induction and the transversality condition. The helical isotopy lemma is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/alexander-markov.html §§4–5, AH 1.12, AH 1.19–20 and AH 3.4
found: 2026-12-28
---

## Statement

**PROVED** AH 1.20. Let \(K\) be a smooth oriented link with labelled components in three-space, disjoint from the vertical axis and with strictly increasing lifted polar angle along each strand. Write \(K^\uparrow\) for its framing by the constant vector \((0,0,1)\), taken modulo the tangent. Given integers \(k_i\), there is again a link \(K'\) with these braiding properties whose vertical framing represents \(K^\uparrow\) with \(k_i\) full twists on component \(i\), up to framed isotopy. The number of strands is free.

## Why it works

**CITED**. Make a helical stretch of the chosen component by a framed isotopy, choosing its slope for the required sign. In that window use the kink going around the axis from AH 1.19. It changes the relative framing by one signed turn while preserving angle monotonicity. A tiny planar curl need not preserve it.

**CHECKED**. The tangent has a nonzero horizontal component, so the vertical field represents a nonvanishing normal class throughout each braided representative. Relative normal framings have integer degrees under an oriented trivialization. After a move of sign \(\operatorname{sgn} k_i\), transport the remaining degrees along the component identifications. The sum of absolute values drops by one. The induction must quantify over all starting braids, because its next input is the modified braid. Exactly \(\sum_i |k_i|\) single-turn corrections suffice given the window lemma.

## Limits

The isotopy itself need not remain braided. The result controls neither the minimum braid index nor the length of a word. The construction of the window is imported, and no claim of framed Markov equivalence by arbitrary stabilizations is needed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No use seen. An isotopy of a framed probe changes the geometric Wilson observable. There is no invariance under these moves in the proposed lattice estimate.
