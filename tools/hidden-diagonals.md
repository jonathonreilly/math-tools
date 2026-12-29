---
name: Completing a quadrilateral from a mixed diagonal
does: Characterize five contrasts of an additive latent model with same-sign binary corrections by a three-dimensional Gram test.
use_when: Four edge contrasts are observed but the two opposite pairs enter as one known mixture.
kind: algebraic
field: Latent-variable statistics
status: proved
checked: CHECKED by Codex by cancellation and coordinatewise rescaling of a Gram realization
source: https://hexagonmath.org/2612.07027v1 §2, Theorems 1 and 4, squared distances and Gram cone
found: 2026-12-26
---

## Statement

PROVED. For four labels \(0,1,2,3\), consider symmetric means
\[
 m_{ij}=a_i+a_j+\sum_k d_k(q_{ki}+q_{kj}-2q_{ki}q_{kj}),\qquad 0\le q_{ki}\le1
\]
with arbitrary \(a_i\) and all \(d_k\) of one weak sign. Observe the diagonal, the four edges \(01,02,13,23\) and only \(\theta m_{03}+(1-\theta)m_{12}\) for the missing pair, \(0\le\theta\le1\). Form \(W_{ij}=2m_{ij}-m_{ii}-m_{jj}\) on the edges and the same weighted mixture \(W_*\) of the two remaining contrasts. The data are realizable iff these five numbers have one weak sign and there are \(x,y\ge0\) with \(\theta x+(1-\theta)y=|W_*|\) such that the hollow symmetric array \(D\) with edges \(|W_{ij}|\), \(D_{03}=x,D_{12}=y\) satisfies
\[
 [(D_{0i}+D_{0j}-D_{ij})/2]_{i,j=1}^3\succeq0.
\]
At most three nonzero corrections suffice.

## Why it works

CHECKED. The additive part cancels, leaving \(2\sum_k d_k(q_{ki}-q_{kj})^2\). Anchor vertex zero at the origin. A Gram factorization gives at most three coordinates. Translate each by its minimum and divide by its nonzero range \(L_k\). Use \(d_k=\pm L_k^2/2\), omitting constant coordinates. Fit the diagonal by choosing \(a_i\). The remaining five observations are then forced. The term in parentheses is the disagreement probability of independent binary variables with those success probabilities.

## Limits

ARGUED. Opposite signs no longer give Euclidean distances. Unknown mixture weight changes the feasible set. This tests realizability, with no unique latent interpretation. I did not check association scans or sampling corrections.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use identified. A few feasible low-rank observables cannot bound unobserved transfer multiplicities.
