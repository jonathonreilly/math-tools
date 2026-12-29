---
name: Invariant slopes bound average intersections
does: Bound mean intersection dimension by testing only invariant subspaces, even for reducible representations.
use_when: Group translates mix subspaces and semisimplicity is unavailable.
kind: bound
field: Representation theory
status: proved
checked: CHECKED by Codex through a quotient filtration and summation by parts
source: https://hexagonmath.org/2612.09566v1 pp. 3, 6–8, Theorem 1.3 and Propositions 4.1–4.3
found: 2026-12-28
---

## Statement

**PROVED.** Let a finite group act linearly on a finite-dimensional space \(V\) over any field. Let \(A,H\) be subspaces, \(a=\dim A,N=\dim V>0\). If every invariant \(P\) satisfies
\(\dim(A\cap P)+\dim(H\cap P)-\dim P\le\delta\),
then
\[
 |G|^{-1}\sum_g\dim(gA\cap H)\le a-a^2/N+\delta .
\]
One disjoint translate suffices for \(\delta=0\). Alternatively if \(\dim(A\cap P)\le s\dim P\) on invariant subspaces then the average is at most \(s\dim H\).

## Why it works

**CHECKED.** Mean intersection with a test space minus \(s\) times its dimension is invariant and supermodular. The maximum exists by finite dimension and finite group. Sums of maximizers maximize, so the largest is invariant. This proves the alternative. Form a flag by repeatedly taking a nonzero invariant space of largest density in the current quotient, projecting \(A,H\) after each step. The slopes \(s_i\) decrease by the weighted-average identity. Write \(n_i,h_i\) for layer dimensions of \(V,H\). Intersection can only grow when split into kernel and quotient, so the mean is \(\le\sum_i s_i h_i\). The partial sums of \(h_i-(1-s_i)n_i\) are at most \(\delta\). Summation by parts costs \(\le s_1\delta\), and \(\sum s_i^2n_i\ge a^2/N\).

## Limits

This controls exact intersections, with uniform averaging over the group. Replacing a rank by an effective dimension needs a new inequality. I did not check the later Gauss-sum results.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Open as a test of sector overlap on a finite truncation. Try the center action on two boundary spaces. Reject if the invariant neutral sector alone gives a large \(\delta\), or the desired quantity counts small angles.
