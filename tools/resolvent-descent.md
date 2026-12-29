---
name: Path contractions for the sign of a complex resolvent
does: Certifies an imaginary-part inequality for every nonsingular M-matrix on a rooted digraph.
use_when: A scalar Schur complement has to preserve its half-plane at every frequency.
kind: algebraic
field: Qualitative matrix theory
status: proved
checked: CHECKED by Codex for the induction and the long-path counterexample, without the full converse.
source: https://hexagonmath.org/2612.07628v1 §3, Lemma 3.1, pp. 4–6
found: 2026-12-28
---

## Statement

**PROVED.** On a finite loopless directed graph \(Y\) mark \(w\). For every out-neighbor \(a\) and in-neighbor \(b\) joined by a simple directed path in \(Y-w\) (allow the length-zero path), require the following recursively.

* For \(a=b\), apply the test to \(Y-w\) marked at \(a\).
* Otherwise the arc \(a\to b\) must be the only simple path from \(a\) to \(b\). Contract the pair in \(Y-w\), removing loops and duplicates, and test at the merged vertex.

No applicable pair means success. This passes iff for every \(N=\kappa I-P,\ P\ge0,\ \kappa>\rho(P)\), with strictly negative off-diagonals exactly on the arcs and zero other off-diagonals, the reciprocal of \(((N+iI)^{-1})_{ww}\) has nonnegative imaginary part. In fact it has imaginary part at least one. Scaling gives at least \(\eta\) at \(i\eta,\ \eta>0\).

## Why it works

**CHECKED.** Eliminate all but \(w\). It suffices that each contributing inverse entry \(ab\) in the deleted graph has nonpositive imaginary part since coefficients are products of two negatives. For equal endpoints use the recursive reciprocal test. Otherwise eliminate everything except \(a,b\). The effective \(ab\) entry is still \(-c=N_{ab}\) by unique passage. Recursion on the contraction controls the inverse entries in the eliminated block joining any allowed exit to any return. Thus \(\Im\sigma_{aa},\Im\sigma_{bb}\ge1,\ \Im\sigma_{ba}\ge0\) in the two-point Schur matrix. Its diagonal real parts are positive by \(|(B+iI)^{-1}|\le B^{-1}\) on the eliminated M-block (Laplace integral) and real Schur positivity. The inverse entry is \(c/(\sigma_{aa}\sigma_{bb}+c\sigma_{ba})\), whose denominator has positive imaginary part.

## Limits

**CHECKED.** A path on \(k\ge3\) vertices with unit arc weights and diagonal \(\cot(5\pi/(4k))\) gives the inverse entry \((\cot(5\pi/(4k))+i)^{-k}\), of positive imaginary part. Small additional arcs preserve this. I did not check lifting every recursive failure, or the later sign-pattern classification. No quantitative spectral separation follows.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. A dense transition graph with a return through three distinct unmarked vertices already fails the universal test. The Wilson weights are far more constrained.
