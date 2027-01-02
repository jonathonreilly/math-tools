---
name: Contact bounds from a framed boundary twist
does: Bound total pairwise contact along one marked curve by its self-intersection and the punctured base Euler cost.
use_when: Many tangencies occur at a small set of parameter values with no triple collision.
kind: bound
field: Algebraic geometry and topology
status: proved
checked: Codex checked the local model, the commutator bound and the saved final defect.
source: https://hexagonmath.org/2612.09431v2 §2 contact proposition, peripheral calculation and boundary coefficient
found: 2026-12-29
---

## Statement

**PROVED.** For smooth connected complex projective curves B,C of genera b,h let \(D\subset B\) have m≥1 points and \(2b-2+m>0\). Take N≥2 morphisms \(u_i:B\to C\), N≥4 if h=0, whose values are distinct off D and have multiplicity at most two everywhere. Let \(k_{ip}\) be zero if label i is alone over p, otherwise its local intersection multiplicity with its partner. With \(\Gamma_i\) its graph in \(B\times C\),
\[
 \left|\sum_{p\in D}k_{ip}-\Gamma_i^2\right|\le2b-2+m .
\]

## Why it works

Frame the i-th mark on the punctured base and replace it by a boundary circle. The sum of frame windings is the degree of its normal line. **CHECKED.** Locally the difference of the two marks winds k times, as for \(0,z^k\). Restoring the frame leaves the difference of the two rotations. Disjoint pair twists have zero boundary coefficient because each fixes an essential arc and they commute.

**CITED.** The arc order gives a homogeneous conjugacy-invariant coefficient of defect one, additive on commuting pairs, taking the central twist to one. The surface relation writes the residual central power as b commutators and m peripheral products. Each commutator costs at most one. The last factor commutes with the preceding product because the total is central, so combining costs only b+m−2 more.

## Limits

Triple points need a different local braid calculation. I have not checked all arc existence cases or the global topological lifting argument.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. A marked surface bundle with an integer central rotation defect is not supplied by the four-dimensional gauge-field integral.
