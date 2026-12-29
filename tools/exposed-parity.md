---
name: Finding plethysm holes by thresholding and parity
does: Detect a missing lattice midpoint in both monomial and Schur support without expanding the plethysm.
use_when: An exterior selection has a small tie layer whose coordinates satisfy an extra congruence.
kind: counterexample
field: Algebraic combinatorics
status: proved
checked: CHECKED by Codex with a new Lean 4.37.1 parity proof for the base cost, missing midpoint and two witnesses. Schur conversion and extension checked by hand. Author code not run.
source: https://hexagonmath.org/2612.07519v2 — Elementary proof section, exposed-face lemma, and infinite family section · [TeX 25](../work/25.txt) lines 104, 108, 178
found: 2026-12-27
---

## Statement

PROVED. For every \(b\ge1,\ m\ge4,\ k\ge5\) integral, \(s_{(b,1^{22})}[h_m]\) in \(k\) variables misses the dominant lattice point
\[
 (42,23,12,9,6)+(23(m-4)+(b-1)m)e_1
\]
with trailing zeros in both monomial and Schur support, although it is the midpoint of two members of each. Take the endpoints \((41,24,14,8,5),(43,22,10,10,7)\) with the same translation.

## Why it works

For \(e_{23}[h_4]\) choose 23 distinct degree-four monomials. Score exponents by \((4,0,-2,-3,-5)\). With suffix \(x=(B,C,D,E)\), cost \(w=4B+6C+7D+9E\) equals 16 minus score. The paper takes all 21 letters below cost 18 and two of the four tied. Subtracting prefix sums shows a strictly decreasing score strictly respects dominance. CITED Schur positivity and Kostka triangularity then identify the two coefficients at any dominant point on the maximal hyperplane, including a missing point.

CHECKED alternative certificate. Set \(o=D\bmod2\). Across all nonnegative suffixes of sum at most four, the positive parts of \(18+o-w\) and \(18-o-w\) sum to 139 and 127. For any selection of 23 distinct letters with \(O=\sum o\), these give
\[
 \sum w\ge281+|O-6|.
\]
Thus score at most 87, and equality forces even fourth coordinate. The midpoint has cost 281 and fourth coordinate nine. [Lean proof](../work/Parity.lean) and [kernel log](../work/Parity2.log) check the two budgets, the universal fence at 281, exclusion and a segment at that cost. No dependence on the paper's search or formalization.

For larger \(m\), penalize extra coordinates by strictly decreasing scores starting at \(-100\). Cost at most 18 relative to the best letter forces all extra coordinates zero and first exponent at least \(m-4\). Translate the base letters. In the semistandard hook use score order, with the best letter first. The long column uses distinct letters and the extra top boxes must all repeat that best letter.

## Limits

Tied scores between coordinate directions can destroy strict dominance. Repeated inner weights are separate letters. The argument detects exposed holes and can miss interior ones.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct bound. Test a convex relaxation of spin admissibility by checking parity on its exposed faces before counting configurations. SU(2) multiplicities and signs still require separate control.
- Plethysm support saturation (2026-12-27) · PROVED counterexamples in the paper. The parity certificate tests other proposed saturated families without a full character expansion.
