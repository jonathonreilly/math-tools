---
name: Two-leg rank witness over arbitrary fields
does: Extract a matrix of rank at least two on any chosen pair of legs of a tensor without a bipartite factorization.
use_when: Generic specialization would require a larger field than the one available.
kind: algebraic
field: Tensor theory
status: proved
checked: Codex checked the minor identity and the two-point polarization in characteristic two by hand
source: https://hexagonmath.org/2612.05476v2 Proposition 1.6.9, pp. 23–24
found: 2026-12-22
---

## Statement

PROVED. Over any field let \(0\ne T\in\bigotimes_{i=1}^r W_i\) with finite-dimensional legs, \(r\ge2\). Assume no nonempty proper bipartition writes \(T\) as one product across that cut. For any two distinct legs \(i,j\) and any fixed bases, one can contract every other leg by either a dual basis vector or a sum of two distinct such vectors to leave a matrix of rank at least two. For a general tensor apply within each irreducible tensor factor.

## Why it works

CHECKED. View \(T\) as a multihomogeneous polynomial \(P=u^t M(z)v\). Any factorization partitions the groups of variables because the degrees in each group are one and the lowest and highest degrees both add. Thus \(P\) is prime. Pick nonzero partial derivatives \(P_{u_a},P_{v_b}\). Neither can be a multiple of \(P\), so \(P M_{ab}-P_{u_a}P_{v_b}\ne0\). Its coefficients in \(u,v\) are two-by-two minors. Keep one nonzero minor. It is homogeneous quadratic in each remaining variable group. Evaluations at single basis vectors recover diagonal coefficients and at pair sums recover cross coefficients by subtraction, even over \(\mathbb F_2\). Specialize one group at a time keeping a nonzero polynomial.

## Limits

The surviving minor may be arbitrarily small over the reals. This is an algebraic existence statement, with no generic-field requirement. I did not verify the imported high-dimensional spectral-flat existence theorem. It is unnecessary here.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), untested as a diagnostic. On a finite spin truncation check if two faces can retain a nontrivial contraction through the rest. The method gives no control on normalized singular values. A nonzero but vanishing second singular value kills a quantitative use.
