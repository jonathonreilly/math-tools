---
name: Exponential integrability from logarithmic band mass
does: Turn a unit-band coefficient bound and a sharp cumulative slope into local exponential moments.
use_when: Frequency separation inside each band is unavailable and an absolute sum diverges.
kind: bound
field: Harmonic analysis
status: proved
checked: Codex checked smoothing and the threshold with a harmonic-series example.
source: https://hexagonmath.org/2612.09436v1 heights.tex exponential-integrability lemma, lines 169–203
found: 2026-12-29
---

## Statement

**PROVED.** Let \(R(w)=\sum a_\nu e^{i\lambda_\nu w}\) be finite, with nonnegative real frequencies. Assume each band [j,j+1) has total absolute coefficient mass at most C/(1+j), j≥0, and all bands below integer J≥1 together have mass ≤ log J+C. Then for any \(0<b<1\),
\(\sup_{|I|=1}\int_I e^{b|R(w)|}\,dw\le C'(b,C)\).

## Why it works

**CHECKED.** Majorize an interval indicator by a fixed translated smooth bump. Its transform bounds band interactions by a summable kernel in the band difference. Thus the squared integral of the tail from J is \(O_C(1/J)\). For level V choose \(J=\lceil e^{(1+b)V/2}\rceil\). The head leaves a linear margin for large V. Chebyshev on the tail gives a decay exponent strictly above b. Integrate in V.

## Limits

The slope one in the head bound matters. For \(\sum_{j\le N}e^{ijw}/j\) the real part on \(1/N<w<1/2\) is at least \(\log(1/w)-O(1)\) by splitting at 1/w and summing the tail by parts. Thus b=1 fails uniformly. This lemma itself needs no hypothesis on zeros.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No current use. A logarithmic sum over scales is insufficient without a common oscillatory variable and an estimate of the band masses.
