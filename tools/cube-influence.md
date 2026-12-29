---
name: Transporting an increasing influence across a cube
does: Lower-bound a partial derivative by making another coordinate determine the rank increment at the updated face.
use_when: Sharp threshold control is available for changing all odds but the desired path varies only some orientations.
kind: comparison
field: Random cluster models
status: proved
checked: Codex checked the face sets, rank alternatives and covariance order by hand.
source: https://zenodo.org/records/25653821/files/03_Center_Flux_and_Peaked_Weights.pdf?download=1 (Paper III pp. 4 and 7–8)
found: 2026-12-26
---

## Statement

PROVED. On a four-dimensional cubical torus with periods at least three, give a face set \(P\) probability proportional to \(q^{-\operatorname{rank}\partial_2|_P}\prod_{f\in P}o_f\) over the finite field \(\mathbb F_q\) of prime power order \(q\), with positive odds. Let \(\eta_f=1_{f\in P}\). For perpendicular faces \(e,f\) sharing an edge of one elementary three-cube, let \(B\) be its four other faces and \(C\) the four other faces incident to the shared edge. Then for every increasing real \(g\)
\[
 \operatorname{Cov}(g,\eta_f)\ge
 \left(\frac{o_f}{1+o_f}-\frac{o_f}{q+o_f}\right)
 \prod_{b\in B}\frac{o_b}{q+o_b}
 \prod_{c\in C}\frac{1}{1+o_c}\ \operatorname{Cov}(g,\eta_e).
\]

## Why it works

CHECKED. The conditional open probability is the larger fraction for a spanned boundary, the smaller otherwise. Both the conditional updates and the law are monotone (CITED FKG via submodularity of rank). Resampling one coordinate in an increasing test decreases its covariance with \(g\) by the mean conditional covariance on that bit. In simulation order update \(B,C\), then \(f\), coupling inputs differing only at \(e\) by common uniforms. Force \(B\) open and \(C\) closed with the indicated product probability. Without \(e\) the shared edge cannot be supplied. With \(e\) the cube boundary supplies the missing face. Other outcomes preserve order. Hence the updated conditional mean minus the displayed coefficient times \(\eta_e\) is still increasing. Apply association.

## Limits

ARGUED. Uniformity requires odds away from zero and infinity for the local forcing event. Independent percolation has no strict difference of the two probabilities. The sharp-threshold theorem used afterward is a separate cited input.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Use to test anisotropic center models. First verify a positive rank expansion and a nonvanishing difference of conditional probabilities for the claimed projection. Neither is supplied for continuous Wilson links, and neutral modes may ignore the twist. Open for auxiliary models only.
