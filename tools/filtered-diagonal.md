---
name: Isolating a spectral weight by growing finite-rank compressions
does: Detect a selected generalized eigencharacter in a trace identity even when the ambient operator has no trace.
use_when: A polynomial removes unwanted families and the remaining spectral radii beat the size of the observation window.
kind: decay-and-gaps
field: Automorphic spectral theory
status: proved
checked: CHECKED by Codex by bounding both trace errors and testing the rank loss on scalar matrices.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Ramanujan-Arthur-Decompositions-of-Cuspidal-Functions-at-Full-Finite-Level-September-24-2026/paper.pdf §5, compression after polynomial filtering and the leading trace
found: 2026-12-26
---

## Statement

**PROVED mechanism, with sufficient bounds made explicit.** Let commuting bounded complex operators $T,P$ preserve both parts of a Hilbert orthogonal sum $E\oplus F$. On $E$ of dimension $m>0$ assume simultaneous upper triangular form with constant diagonals $a,p$, respectively, $R=|a|>0$, $p\ne0$. On $F$ assume $\|T^nP\|\le C r^n$, $0\le r<R$. Let $Q_n$ be finite-rank orthogonal projections, $d_n=\operatorname{rank}Q_n$, $\Pi$ the projection onto $E$. Suppose
$$d_n(r/R)^n\to0,\qquad (1+n)^{m-1}\|(1-Q_n)\Pi\|\to0.$$
Then $\operatorname{Tr}(Q_n T^n P Q_n)/a^n\to mp$. An identity setting these traces to zero for every sufficiently large $n$ is impossible.

## Why it works

**CHECKED.** The full $E$ trace is $mpa^n$ even with nilpotents. Move one projection by cyclicity for the finite-rank $E$ term. Its error is at most $m\|T^nP|_E\|\|(1-Q_n)\Pi\|$, and a binomial expansion bounds the norm by $C_E(1+n)^{m-1}R^n$. The $F$ term costs at most $d_n C r^n$. No trace of the uncompressed $F$ term is taken.

**PROVED construction.** Kill each algebraic family missing the target by a Laurent polynomial nonzero there raised above the generalized weight length. In the remaining families the log-modulus vector is the orthogonal projection of the target off the twisting center. Pairing with the target loses the squared length of its central projection. A nonzero loss for every remaining family gives strict separation near that direction for a finite list. Uniformly bounded matrix sizes and norms on fibers allow a slightly enlarged radius by triangularization. The paper uses induction for strictness and a rotation identity for the vanishing contradiction. Those inputs were not verified.

## Limits

**CHECKED.** On $d_n$ identical modes at $r$, the rank factor is exact. Spectral radius alone cannot supply the norm estimate for nonnormal operators of growing size. This is a test for occurrence under a signed identity. The existing compressed-trace entry estimates a positive thermal trace under a compressed gap.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing with a positive time weight in place of a hard cut. Charge the discarded trace and bound the retained modes together. Reject if multiplicity consumes the decay or a near-vacuum mode evades every filter. See the [four-rectangle test](../coverage.md#four-rectangle-test).
- Generalized Ramanujan (2026-12-26) — ARGUED, open in other settings. Look first for a contour with zero projection loss.
