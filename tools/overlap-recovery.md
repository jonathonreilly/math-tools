---
name: Recovering a source from signed complementary correlations
does: Recover a bounded compact source up to reflected complementation by splitting its transform into parity parts.
use_when: Both signs of the lag are available and the two factors sum to a known symmetric window.
kind: rigidity
field: Fourier phase retrieval
status: proved
checked: Codex checked the transform identity and the global sign ambiguity by hand.
source: https://hexagonmath.org/2612.07534v1 §2.2, Theorem 2.2, p. 7
found: 2026-12-27
---

## Statement

**PROVED** Let J=1_{[−1,1]}. For measurable real 0≤h_i≤J assume ∫h₁(t)(J−h₁)(t+y)dt = ∫h₂(t)(J−h₂)(t+y)dt for every real y. Then h₂=h₁ or h₂(t)=J(t)−h₁(−t) almost everywhere. No balanced mass hypothesis is needed.

## Why it works

**CHECKED** Write 2h=J+e+o with e even and o odd. For the correlation C the Fourier identity 4Ĉ=(Ĵ−ô)²−ê² follows by reflecting the first factor. On the real axis the odd transform is purely imaginary, so −2Ĵô is known from the imaginary part. The isolated zeros of Ĵ are removable for recovery by continuity. The real part now gives ê². Compact support makes both competing even transforms entire. Their sum times their difference vanishes identically, hence one factor vanishes identically. Changing the global sign of e gives precisely the second solution.

## Limits

**CHECKED** Symmetrizing the data loses the linear term. No stable recovery near zeros is guaranteed. The paper’s numerical optimization is unrelated to this exact step.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, failed for an even two-point function alone. Reflection symmetry erases precisely the odd information used here.
