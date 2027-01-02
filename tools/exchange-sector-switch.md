---
name: Forcing a two-label mode below every tagged mode
does: Locate an exact switch in the lowest permutation sector after adding collective rotation.
use_when: One-label estimates are being extrapolated to a full permutation gap.
kind: counterexample
field: Spectral graph theory
status: proved
checked: CHECKED by Codex · verified the minimal-support reduction and constructed a rotation-invariant two-label minimizer
source: https://hexagonmath.org/2612.09607v1 · Exact Sector Crossing in Ring Exchange, exchange split and crossing theorem
found: 2026-12-29
---

## Statement

PROVED. On complex functions on \(S_N,\ N\ge4\), let \(L_c\) rotate all sites by one and \(R_{ij}\) swap labels. For \(J,\epsilon>0\) the smallest Rayleigh quotient off constants of
\[
 J\|L_c f-f\|^2+\frac{\epsilon}4\sum_{i,j}\|R_{ij}f-f\|^2
\]
is \(\min\{N\epsilon+2J(1-\cos(2\pi/N)),\,2(N-1)\epsilon\}\). The first value is the standard sector floor, the second the \([N-2,2]\) floor.

## Why it works

CHECKED. Among minimizers choose one depending on the fewest labels \(S\), \(m=|S|\le N-1\). Indeed \(N-1\) positions determine the permutation, and every label swap preserves the minimizing eigenspace. For each \(i\in S\), summing \(R_{ij}f\) over \(j\notin S\) and \(j=i\) gives a minimizer or zero depending on fewer labels. It vanishes. Thus crossing swaps cost \(m(N-m+1)\|f\|^2\) before the factor \(\epsilon\). For \(m\ge2\) this is at least \(2(N-1)\|f\|^2\). Take the adjacency indicator of two specified labels on the cycle minus \(2/(N-1)\). It has zero row sums, internal swap invariance and zero rotation cost, attaining the bound. A single label instead pays the cycle Fourier gap and exchange cost \(N\). The same calculation applies within each invariant sector.

## Limits

Collective rotation is essential to this counterexample. It is outside the usual pair-interchange hypothesis. I did not check all strict exclusions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Failed inference test. A scalar sector estimate by itself cannot exclude a lower orthogonal excitation. The model has no Wilson representation identified here.
