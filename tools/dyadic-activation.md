---
name: First activation on an interval of dyadic equality
does: Force a contradiction when a bounded integer defect grows under doubling and equality demands simultaneous partners.
use_when: A class becomes visible at an isolated event where its prescribed product must vanish.
kind: rigidity
field: Equivariant Morse theory
status: proved
checked: Codex checked the parity accounting and propagation by hand. Lean checked the slack and equality case (doublingSlack).
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Infinitely-many-closed-geodesic-images-on-every-Riemannian-sphere-September-24-2026/paper.pdf §10, free rank and torsion, doubling and first activation, with §§3 and 7
found: 2026-12-26
---

## Statement

PROVED (abstracted final argument). On positive regular cuts, the complement of a locally finite critical set closed under doubling, take a bounded nonnegative integer T constant on every regular interval. At each cut a let $T(a)=B(a)-V(a)$. Assume at each regular $2L$
$$
 B(2L)-B(L)=2(N+J),\qquad
 V(2L)=V_e+N+\sum_i h_i,\qquad V(L)\ge V_e-J .
$$
Here $J\ge0,\ N=\sum_i b_i$, the finite-support indicators $b_i,h_i$ refer to $2L$, and $0\le h_i\le b_i$. Suppose each $b_i$ is nondecreasing with the cut and constant on regular intervals. For each i that turns on at a crossing, $h_i$ is zero immediately after that crossing. Suppose every bounded open regular interval I of positive width has some dilate $2^k I,\ k\ge1$, containing two regular cuts with a $b_i$ absent at the first and present at the second. These hypotheses are inconsistent.

## Why it works

CHECKED. Subtraction gives $T(2L)-T(L)\ge J+\sum_i(b_i-h_i)$. Take a regular interval of maximum T. Every regular cut in each dilate has regular successive halves, hence still attains the maximum. Equality forces all partners present whenever their first member is present. Local finiteness gives a first crossing in the indicated dilate, a contradiction. No monotonicity of T between arbitrary cuts is used.

PROVED in the application under finitely many prime geodesic images. B is total reflection rank relative to constant loops, V the rank from global classes. For the full orthogonal group use the degree-two Euler variable U. A free generator contributes once modulo U and a finite U-torsion string contributes once each to the kernel and cokernel. Gysin and high-degree fixed restriction identify free rank with $B(L)$. The odd-stage bottom classes occupy N independent torsion slots. J is unused torsion capacity, so the even classes lose at most J on passing to the free quotient. In two high degrees of opposite parity their independent images inject on the fixed locus. The weight-two Gysin map on global images surjects onto the preceding degree and kills the current injected image, giving $V(L)\ge V_e-J$.

Count each evaluation-cup partner only modulo **all** bottoms in its degree. Odd bottom degrees contain an arithmetic progression of step $4(n-1)$. Resonance and finitely many excluded bounded-width bands supply an activation in a long dilate. At the crossing a neighborhood of every critical loop evaluates away from one chosen point of the sphere, killing the evaluation cup on the local pair.

## Limits

A real-valued bounded defect need not attain its supremum or ever have equal consecutive values. Even for integers a single maximizing cut need not catch a crossing. I did not reprove the global equivariant basis or local Morse comparison.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Failed directly. The pressure defect is real-valued. A bounded increasing sequence can have positive increments forever, and the required direction of growth and partner rule have no Wilson derivation.
- ARGUED · Closed-geodesic infinitude on projective spaces (2026-12-26) · Check for torsion lifts and a global product vanishing on each local crossing. Failure of the partner inequality stops this route.
