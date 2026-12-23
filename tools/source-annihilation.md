---
name: Disjoint probes annihilating a local expansion
does: Refute a proposed local approximation without estimating any of its coefficients.
use_when: Candidate terms are local after angular averaging or separate two controlled sources.
kind: counterexample
field: Analysis
status: proved
checked: Scan author checked the finite-volume four-corner version
source: Hexagon 2612.05313v1 [Yuanyang Hu, Theorem 1.1, Lemmas 2.2–2.3 and 3.1](https://hexagonmath.org/pdf/2612.05313v1#page=4) [2026-12-21 L363–374](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L363-L374)
found: 2026-12-21
---

## Statement

For smooth radial probes with disjoint compact supports, the bilinear Fourier pairing against a finite sum of homogeneous multipliers whose spherical averages vanish or are constants times nonnegative even powers of radius is zero. For bounded separated insertions $A,B$ at fixed coarse field $U$ put $F(s,t)=\log\int e^{-S(U,V)+sA+tB}dV$ with positive finite normalization. Any sum of single-source functions within error $\epsilon$ at four rectangle corners forces the alternating difference of $F$ there to be at most $4\epsilon$ in absolute value.

## Why it works

Radial Fourier factors remove zero angular means and even powers become local Laplacians. In the source a second contrast coefficient couples the supports through a covariance tail of order $\epsilon^\gamma$ for $d<\gamma<2d$. In the finite test $\partial_{st}F(0,0)=\operatorname{Cov}(A,B|U)$ and differencing cancels the entire candidate.

## Limits

The source allows exceptional contrasts. Bounds on values alone do not bound derivatives. Source perturbations must be covered by the approximation.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. Test before integrating coarse variables. A long response after all integrations can arise from a local action. Include translated multiplicities when comparing with a remainder.
