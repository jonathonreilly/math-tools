---
name: Creating repeated sums by matching minors and thickening
does: Turn directional alternatives in a finite coloured table into exact collisions with different column labels.
use_when: Products have an additive lattice coordinate after the quotient colour is fixed.
kind: construction
field: Geometric group theory
status: proved
checked: CHECKED by Codex by verifying both swaps and the norm cutoff
source: https://doi.org/10.5281/zenodo.25656483 PAPER.pdf §§3–5, Lemma 4 and Proposition 6 pp. 2–4
found: 2026-12-26
---

## Statement

PROVED in group coordinates. CHECKED table version. Let W(k,s) be nonempty finite subsets of Z^r for rows and columns in the same finite set H, |H|≥2, r≥1. Given a column s with offset u and row k, outputs are (k,v+u) for v∈W(k,s). Suppose for every nonzero integer vector p∈Z^r there are distinct rows a,c and a vector h such that, in each column s, match v∈W(a,s) to v+h∈W(c,s) whenever possible. Each unmatched entry in either cell must be improvable in its own cell by at least b=‖p‖∞ in dot product with p.

Then finite nonempty offset sets U_s can be chosen so every output using them occurs with two different columns. More generally one may use a finite family of such comparisons indexed by α with vectors F_α∈Z^r satisfying max p·F_α ≥ b for all p. For this version row a is fixed per α and its comparison is required only when 2p·F_α ≥ b. For the first version use the same missing row a for all directions **or** combine the resulting directional comparisons as described below.

## Why it works

For a fixed missing row a take B_a(s) to consist of sums over bijections of the remaining rows onto the columns except s, choosing one entry per matched cell. Adding an output from row k≠a repeats a row. Swap which occurrence is outside the sum. For k=a replace unmatched entries in a and c by their cell maxima, then exchange partners. The translation h cancels. Each move changes the external column and either preserves the full vector or gains at least b.

For the F version let C bound the ℓ¹ distances between unshifted outputs over all minors. Unite the offset sets shifted by (2C+2)F_α. On a bad piece switch to a maximizing piece and any different column in the same row. The gain is at least (2C+2)b/2−Cb=b.

CHECKED extension for varying a without F. For real directions of unit sup norm the same comparison holds with b=1. This follows from rational density and closedness of the finite choices of matched pairs and replacements. On a neighbourhood of each direction the same comparisons work with margin 1/2. Use Euclidean unit directions instead, reducing the margin to 1/(2√r). Select a finite Euclidean δ-net of such directions with δ smaller than one quarter of a common working radius (finite entries give a uniform radius). Shift each corresponding minor by a large multiple M of its net vector rounded to the nearest lattice point. A piece outside its working radius loses at least M(radius²−δ²)/2 in projection to a nearest piece, up to bounded rounding and unshifted errors. Increase M so this dominates all errors and leaves the common margin.

Finally add all integer offsets u in a Euclidean ball to each piece. Use direction u/‖u‖₂ for u≠0. For new minus old output w, correcting u to u−w costs ‖w‖²−2u·w in squared radius. With margin η>0 and max ‖w‖=D it is nonpositive beyond D²/(2η). Take radius D+D²/(2η). Inside the threshold any correction fits, including at zero. Distinct columns persist.

## Limits

A projected tie without a partner is insufficient. Factorial minor sizes and a large ball are possible. The net variant is my argument, independent of the paper's explicit F construction. No audit of the companion classifications.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No present use. Even exact collisions of weight labels need not cancel matrix amplitudes.
- Kaplansky's unit conjecture, ARGUED. Repeated products are a support test only. Reject candidate supports if the coefficient equations for a two-sided inverse already contradict one another.
