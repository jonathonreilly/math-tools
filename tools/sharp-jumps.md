---
name: Divergence from dense coefficient poles
does: Disprove convergence of sharp spectral sums despite smooth reconstruction at every fixed parameter.
use_when: Individual terms are meromorphic in a parameter and some orders become resonant densely.
kind: counterexample
field: Conformal block summation
status: proved
checked: CHECKED by Codex — checked the Baire construction, the Gamma pole parity and the jump argument.
source: https://hexagonmath.org/2612.05733v1 — §19, What a sharp cutoff loses
found: 2026-12-22
---

## Statement

PROVED (abstract jump test). On a real open interval, away from a countable exceptional set, suppose a locally finite expansion has isolated orders $\beta_n=O_t(n^2)$ whose **entire** jumps in the sharp cutoff are $a_n(t)r^{\beta_n(t)}$, independent of angle. Suppose $a_n$ are meromorphic near the interval and the union of their real poles over $n\ge N$ is dense for every $N$. On a dense $G_\delta$ of parameters the sharp partial sums are unbounded for every fixed $r>0$ where defined, also after angular averaging.

## Why it works

CHECKED. For each $N$ the union of regular sets $|a_n|>e^{n^3}$ for $n\ge N$ is open dense. Intersect and omit the exceptional points. Along the resulting subsequence any fixed exponential cost in $n^2$ loses. A bounded partial sum could not have these jumps.

In the paper $1<t<3/2$, $u_j=jt-1$, $P(u)=\Gamma(1+u)/\Gamma((1+u)/2)^2$ and $Q(u)=P(-u)/P(u)$. The coefficient contains $Q(u_n)$ once and earlier factors with nonzero finite prefactor. At $t=p/n$ with odd numerator and dyadic denominator in lowest terms, $u_n$ is positive even, producing a simple pole. For $j<n$ no $u_j$ is integral.

## Limits

An isolated summand inside a degenerate grade does not suffice. The identification of that entire FK grade and the thermal fusion rule were not checked. Category need not imply positive measure.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested for short-distance expansions. Check first for a continuous parameter with dense isolated poles after grouping all symmetry partners. No such structure is known here for a fixed compact group. This is a warning against inferring sharp convergence from smooth windows.
