---
name: Sharp cyclic matching price bound
does: Control the excess of a reversed mixture over the most expensive forward matching by one twelfth of total length times a concentration factor.
use_when: Three pairings of four points have asymmetric weights and the metric has nonpositive curvature.
kind: bound
field: Tensor complexity and metric geometry
status: proved
checked: CHECKED by Codex by expanding both cyclic orders and checking the extremizer.
source: https://github.com/JRMark-Lab/math-physics-papers/blob/b2b1dffe16b9f97d216e1ab7b96c71dce1f6df52/papers/2026/005-geometric-price/paper.tex §3 cone and gap lemmas and gain proposition
found: 2026-12-26
---

## Statement

PROVED. For four points let \(\ell_i\), \(i\in\mathbb Z/3\), be the sums of distances on the three perfect matchings. It suffices that the three numbers are nonnegative and each square is bounded by the sum of the other two squares. This holds in CAT(0). With \(v_i^\pm=2\ell_i+\ell_{i\pm1}\) and any probability vector \(q\),
\[
 \sum_i q_i v_i^--\max_i v_i^+
 \le (3\max_i q_i-2)_+\,\frac{\sum_i\ell_i}{12}.
\]

## Why it works

CHECKED. For the two diagonals the CAT(0) midpoint inequality bounds the sum of squares by the sum of the four squared sides. Add twice Ptolemy (CITED) to get the matching-square condition. Rotate the largest entry to last. If the first exceeds the second, the largest possible weighted pair is already forward. Otherwise write \(x\le y\le z\) and \(g=\min(y-x,z-y)\). The forward maximum is \(2z+y-g\), while each other reversed term loses at least \(3g\) from \(2z+y\). The inequality \((y+g)^2\le(y-g)^2+y^2\) forces \(y\ge4g\) for \(g>0\), then \(z\ge5g,\ x^2\ge2yg+g^2\ge9g^2\). A rectangle of sides 3 and 4 gives sums \(6,8,10\) and equality for \(q_2=1\).

## Limits

Triangle inequalities alone allow \(1,2,3\), doubling the factor. Applying this to all tensor spectral points requires the paper's unverified curvature hypothesis.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Failed as a generic estimate for Wilson line costs. Even group angles on the diagonal circle of SU(2) give four quarter-turns with sums proportional to \(1,1,2\), violating the square condition. A different price metric would need proof.
