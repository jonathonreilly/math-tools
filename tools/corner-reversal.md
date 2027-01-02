---
name: Two orientations of a mixed difference at one fixed corner
does: Convert a one-sided mixed-difference estimate into a two-sided pointwise bound by suppressing all other corners.
use_when: Positive increments can erase an active coordinate from either side modulo an invisible subspace.
kind: comparison
field: Arithmetic cohomology
status: proved
checked: CHECKED by Codex in Lean 4.33.1 for the ordered-ring corner bound and scalar obstruction, see work/Corners.lean
source: https://hexagonmath.org/2612.09483v1 §4 Proposition 4.3 p. 8, §5 Lemma 5.1 and (5.4)–(5.6) pp. 9–10
found: 2026-12-29
---

## Statement

PROVED in the paper with vanishing errors under its frame, spectral and interpolation hypotheses. CHECKED quantitative abstraction. For \(k\ge1\), on a k-dimensional box write
\[
 \Delta F=\sum_{q\in\{0,1\}^k}(-1)^{k-|q|}F(q)
\]
with \(|q|\) the number of upper choices. Suppose on each of two admissible boxes \(\Delta F\le a_\pm\), and the same target with value x occurs at a designated corner of sign + and − respectively. Suppose every other corner on the respective boxes satisfies \(|F(q)|\le e_\pm(q)\), with sums \(E_\pm\) over those other corners. Then
\[
 -a_- - E_-\le x\le a_+ + E_+ .
\]
One may take limits with k fixed. The discrepancy need not itself be monotone.

## Why it works

Subtract the single-corner array, then bound the remaining signed sum by total absolute error. Changing one lower/upper choice reverses its sign. In §5 each active edge has a linear image X. For an upper target at p, choose a positive increment U with \(X(U)=X(p)\) and start at \(p-U\). For a lower target choose \(X(U)=-X(p)\) and start at p. After compact truncation the other endpoint has small image. Any other corner then has a removable edge. A squeeze using two positive representatives of opposite images and the lower-edge induction gives an error uniform in the other bounded data. The mixed inequality comes separately from a comparison of section quotients, subdivision and a uniform closing cost.

## Limits

If each error is e one pays \((2^k-1)e\). Smallness is needed even when many coordinates change together. Positivity in the original cone is compatible with opposite images only if the image cone permits it. CITED positive interpolation and the frame assumptions were not verified. The independent kernel proof covers the finite algebra, not those premises.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Failed for direct vacuum deletion. With one coordinate per transfer slab, deleting any slab by the top projection leaves zero log defect. The all-upper mixed difference therefore costs the entire target, strictly positive with any excited eigenvalue. See the transfer calculation in coverage.md. An application to a subtracted remainder would need both positive lifts and an independent signed estimate for that remainder.
