---
name: Boundary normalization before three-lines interpolation
does: Removes a logarithmic loss when continuing an analytic signal from a tangent disk to the opposite boundary point.
use_when: The boundary signal is small and its first derivative is bounded.
kind: bound
field: Statistical inverse problems
status: proved
checked: Codex verified the Möbius map, denominator and interpolation constants
source: https://hexagonmath.org/2612.05847v1 §3, equations (4)–(7), pp. 2–3
found: 2026-12-22
---

## Statement

PROVED · Suppose \(F\) is analytic in the unit disk, continuous on its closure, \(|F'|\le2\), \(0<A=|F(-1)|\le2\). If \(0<\eta<1\) and \(|F|\le t\) on \(|z-(1-\eta)|\le\eta\), then
\[
 t\ge3\exp[-8\log(15/2)/(\eta A)].
\]
In particular differences of probability generating functions of laws on nonnegative integers with means at most one satisfy these hypotheses with \(t\) the \(\ell^1\) distance after independent binomial thinning at rate \(\eta\).

## Why it works

CHECKED · Divide by \(A+1+z\). Its modulus dominates both \(A\) and \(|1+z|\), giving a global bound 3 for the quotient. At \(z_*=-1+A/4\) its modulus is at least \(2/5\). Under \(w=(1+z)/(1-z)\) the observation disk becomes \(\Re w\ge(1-\eta)/\eta\). On \(\Re w=1/\eta\), \(|1+z|=2|w|/|1+w|\ge1\). Three-lines now gives \(2/5\le3^{1-\theta}t^\theta\) with \(\theta=\eta A/(8-A)\ge\eta A/8\). The interior lower bound stays constant as \(A\) shrinks.

## Limits

This is pairwise separation. It requires neither a known sign nor a known \(A\) for the estimator. The resulting exponential can still be tiny. I did not check the finite optimization or sample budget. The source's parity-conditioned binomials give an exponential obstruction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Try a generating function of winding weights after subtracting the extensive term. First check a uniform derivative bound at the problematic boundary and analyticity up to it. Zeros of a partition function obstruct taking a logarithm. An exponentially small separation alone cannot prove a pressure upper bound.
