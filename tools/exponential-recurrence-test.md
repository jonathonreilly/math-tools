---
name: Exponential weights against a local recurrence
does: Exclude low-order constant-coefficient recurrences from a rectangle of large generating-function values and a weighted tail gap.
use_when: Unknown recurrence coefficients allow cancellation at any one evaluation point.
kind: rigidity
field: Diophantine approximation and combinatorics
status: proved
checked: Codex checked the interpolation loss, convolution margins and exponent comparison by hand.
source: https://doi.org/10.5281/zenodo.25646723 §5.2–5.3, pp. 21–22, proof of Lemma 5
found: 2026-12-26
---

## Statement

PROVED, general form of the calculation. For unbounded integer scales \(d\) take a bilateral Laurent series \(F=\sum_{m\in\mathbb Z^2}f_m z^m\), absolutely convergent on \(R_d(I\times J)\), where \(R_d\to\infty\) and \(I,J\) are fixed nondegenerate closed intervals in \((1,2)\). Suppose uniformly there
\[
 |F(z)|\ge R_d^{Ad-o(d)},\qquad
 \sum_{m\notin E_d}|f_m z^m|\le R_d^{Bd+o(d)} .
\]
For \(A>B+2\delta,\ \delta>0\), no nonzero complex polynomial \(Q\) of degree at most \(\lfloor\delta d\rfloor\) in each variable can make all coefficients of \(QF\) vanish on \(E_d+[0,\lfloor\delta d\rfloor]^2\) at sufficiently large scales.

## Why it works

CHECKED. Normalize the largest coefficient of \(Q\) to modulus one. Scaling the variables by \(R_d\) leaves at least one coefficient of modulus at least one. On a fixed interval of length \(l\), equispaced Lagrange interpolation in degree \(n\) has denominators \((l/n)^n j!(n-j)!\) and numerator coefficient sums at most \(3^n\). Tensoring gives a point where \(|Q|\ge e^{-O(d)}=R_d^{-o(d)}\). All surviving product terms outside the vanishing region come from the tail and cost at most \((1+\delta d)^2(2R_d)^{2\delta d}\) times its bound. This contradicts the lower estimate.

In the paper a difference along each primitive side of an open lattice cone turns the sector indicator into the finite semiopen parallelogram. This preserves an interior recurrence after a fixed boundary loss. The two exponents are 1.94 and 1.8 with \(\delta=1/1000\).

## Limits

The paper's walk estimates supply the gap. I checked the deduction given those estimates, not the full continued-fraction and Diophantine argument. A large value at one point is insufficient.

## Tried on

- Erdős problem 168 (2026-12-26) PROVED use in §5. Seek the same obstruction for other forbidden multiplicative patterns. Test whether the doubly differenced transform has a large rectangle free of cancellation.
- Yang–Mills (2026-12-26) ARGUED. No direct use. Ruling out short recurrences would obstruct some finite-state descriptions without giving a gap.
