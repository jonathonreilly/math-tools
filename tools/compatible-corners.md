---
name: An integrable lcm weight for compatible rectangles
does: Absorb overlapping divisor costs in a fourth trace into a bounded logarithmic moment.
use_when: Four corner moduli share one summation variable but their offsets vary along two independent directions.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by hand the pairwise gcd charge and offset count. External prime estimates not verified.
source: https://hexagonmath.org/2612.09468v1 Lemma 4, pp. 4–5
found: 2026-12-29
---

## Statement

PROVED. For \(Y\ge2\), take integers \(7Y\le L_{ij}\le16Y\) for \(i,j\in\{0,1\}\), and integer \(|a|,|b|\le2Y\). Write \(m=\mathrm{lcm}_{ij} L_{ij}\). Set \(W=Y^4/m\) if some \(w\) satisfies all \(w+2ia-jb=0\bmod L_{ij}\), and zero otherwise. Then
\[
 Y^{-6}\sum_{L_{00},L_{01},L_{10},L_{11},a,b} W^{7/6}\ll (1+\log Y)^{16}.
\]
An extra independent shift averaged over \(O(Y)\) values costs only a constant.

## Why it works

CHECKED. Let \(g\) be the largest pairwise gcd. Prime by prime, the sum of four valuations minus their maximum is bounded by the sum of the six pairwise minima. Thus \(Y^4/m\le g^6\). A maximizing pair forces one linear combination of the offsets to vanish mod \(g\), with a nonzero coefficient of absolute value at most two. This leaves \(O(Y^2/g)\) pairs since \(g\le16Y\). It pays for \(W^{1/6}\). Grouping by \(m\) leaves \(\sum_{m\le(16Y)^4}\tau(m)^4/m\), bounded by the harmonic sum for the 16-fold divisor function. PROVED in the application, expanding a trace of \((MM^T)^2\) gives these offsets. Hölder now separates \(W\) from a signed correlation.

## Limits

A congruence that is automatic gives no saving. Counting actual w by O(X/m) in an interval of length X needs m at most X or a separate endpoint term. This controls the arithmetic weight only.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Common windings would have to give varying congruences with a genuine offset saving. Identical windings give none.
- Hadamard conjecture (2026-12-29) — PROVED for this replacement step in the density argument. It gives no worst-target bound.
