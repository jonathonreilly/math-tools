---
name: Identical initial heat traces with separated spectral edges
does: Construct two strictly positive reversible Markov semigroups with equal integer heat traces through any prescribed order and very different gaps.
use_when: A proposed inference from traces has no dimension bound or control of spectral multiplicity.
kind: counterexample
field: Spectral theory and inverse problems
status: proved
checked: Codex proved the integer moment identities and edge separation in Lean and checked the Markov realization by hand.
source: https://hexagonmath.org/2612.08373v1 §§2–4, pp. 1–3 (motivation) and https://hexagonmath.org/2612.08372v1 Theorem 1, pp. 1–2 (motivation), local derivation in work/Geometric.lean
found: 2026-12-26
---

## Statement

CHECKED, a transfer developed here. The papers supply the ideas of exact indistinguishability and positive moment witnesses. They do not state this result.

For each integer \(n\ge2\) and \(0<c<1\), two continuous-time reversible Markov chains on the same finite set with uniform stationary law can have strictly positive transition matrices at every positive time and
\[
 \operatorname{Tr}P_+(k)=\operatorname{Tr}P_-(k)\quad(0\le k<n,\ k\ \text{an integer}).
\]
Their respective second eigenvalues at time one are \(c\) and \(c/2\). Thus the positive generator gaps are \(-\log c\) and \(\log 2-\log c\). One may let \(n\) grow and \(c\) tend to one.

## Why it works

CHECKED. Form \(A(z)=\prod_{j=0}^{n-1}(z-2^j)=\sum_{i=0}^n a_i z^i\). Use the positive and negative parts of \(a_i\) as integer multiplicities on the two sides for the eigenvalue \(c\,2^{i-n}\). Add one common vacuum at one. The difference of traces at \(k\) is \((c\,2^{-n})^k A(2^k)\), including \(k=0\) for equal sizes. The leading two coefficients are \(1\) and \(-(2^n-1)\). For \(n=2\) the lists of excitations are \((c,c/4,c/4)\) and \((c/2,c/2,c/2)\).

CHECKED in [Lean](../work/2026-12-26/b00/Geometric.lean). Multiplying by each new factor shifts labels up one and adds \(2^j\) copies from the other sign. The kernel verified matching of unscaled integer moments, the upper label bounds and occurrence of the top positive label. The coefficient formula and the following realization are hand arguments.

Order either full list \(1=\lambda_1>\lambda_2\ge\cdots\ge\lambda_d>0\). Choose nested partitions into \(i=1,\ldots,d\) cells by splitting one cell at a time. Let \(E_i\) average within cells, with \(E_0=0\). The differences \(E_i-E_{i-1}\) are mutually orthogonal rank-one projections. Put
\[
 P(t)=\sum_{i=1}^d\lambda_i^t(E_i-E_{i-1}).
\]
This gives the semigroup law and \(P(0)=I\). Telescoping gives a convex combination of stochastic symmetric projections with weight \(1-\lambda_2^t>0\) on uniform averaging for \(t>0\).

## Limits

The dimension is \(1+\tfrac12\prod_{j=0}^{n-1}(1+2^j)\). Restrictions on state count, locality or a uniformly bounded heat trace can preclude these examples. At fixed dimension enough powers recover the characteristic polynomial. This construction says nothing against a sufficiently small upper bound on a particular trace.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED as an abstract test. For \(n\ge3\) even time-one purity agrees. Both excited traces at time one are at least \(c\), so neither passes a small-tail test near \(c=1\). Reject an inference that mere agreement of early transfer traces or positivity transports a gap. ARGUED, there is no Wilson realization here.
