---
name: Marginal compression by balanced column permutations
does: Changes observable entropy while preserving energy counts, column sums and designated joint distributions.
use_when: A local hidden register selects a readout inside disjoint bounded rectangles.
kind: construction
field: Statistical mechanics
status: proved
checked: Codex — checked the bijection and rational support bound on fixed rectangles
source: https://hexagonmath.org/2612.08313v1 §§2.1–2.4, rectangle construction and entropy
found: 2026-12-26
---

## Statement

PROVED, finite mechanism. Take disjoint rectangles of even height determined by auxiliary data, a fixed initial preference sign array balanced separately in each used column segment, and independent uniform private indices per rectangle. A reference index selects an array with a rational law on balanced arrays. Fix \(m\) rational tests, for example every outcome indicator on each permitted observed subset. There is a rational replacement law on at most \(m+1\) balanced arrays matching all test means, hence of entropy at most \(\log_2(m+1)\) bits. Use one common index denominator for both laws across finitely many shapes.

At each site use the new preference \(p\) in the energy
\[
 B(1_{w\ne p}+1_{S\ne w})-hS
\]
for neutral and visible signs \(w,S\), with fixed \(B>0\) and common field \(h\). Additional energy may depend only on the fixed auxiliary data, with no preference-dependent index cost. Both choices have identical counts by background energy and each column’s total \(S\). If the tests specify the observed joint laws of the preference arrays, those of the emitted signs agree as well under Gibbs sampling.

## Why it works

CHECKED. With more than \(m+1\) positive atoms there is a rational affine dependence on the test vectors. Move until a coefficient first vanishes. Repeat. For a fixed index match plus positions in each segment in order between the two arrays, and likewise minus positions. Transport the pair \((w,S)\) by that permutation. It is invertible, pairs both energy penalties and preserves column sums. The sign partition factor depends only on the preference counts, so the private index is still uniform. Conditional on preferences the output is a product channel.

## Limits

PROVED. The full example uses marks to locate disjoint rectangles and a cycling preference to obtain balanced segments at low temperature. Matching a list of separate marginals does not match the joint law of their union unless tested. I did not check the full cold-limit controller.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct upper bound. This construction preserves the partition function exactly, so changing an emitted entropy alone cannot change the Wilson defect. Test whether any proposed entropy proxy is invariant under such readout permutations.
