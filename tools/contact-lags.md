---
name: Counting distinct contact lags with a signed energy test
does: Force many different recurrence times from accumulated squared responses, allowing arbitrarily many negative pairings.
use_when: A sequence of test vectors has sparse positive contacts at short separations and nonpositive long-range interactions.
kind: multiscale
field: Potential theory and dynamics
status: proved
checked: CHECKED by Codex with explicit constants for the Hilbert step. Construction of the Green charges in rough domains not fully checked.
source: https://hexagonmath.org/2612.07518v1 — The two energy sums, contact estimate (C1) and first set of intersections, following Ye and Chen · [TeX 24](../work/24.txt) lines 2329, 2352
found: 2026-12-27
---

## Statement

PROVED mechanism in (C1). CHECKED quantitative abstraction. In a real Hilbert space take a finite sequence \(p_i=a_i-b_i\), integer \(q\ge1\), \(\|a_i\|^2,\|b_i\|^2\le M\). Suppose \(\langle p_i,p_j\rangle\le0\) if \(|i-j|\ge q\). For \(0<|i-j|<q\) a positive pairing of two \(a\)'s or two \(b\)'s requires \(|i-j|\) in one fixed set of \(P\) lags. If \(v_i\ge0,\ \langle p_i,g\rangle\ge v_i/2,\ \|g\|^2\le4\gamma\), then
\[
 \sum_i v_i^2\le192M\gamma(1+2P).
\]

## Why it works

CHECKED. Partition into consecutive blocks of \(q\). Within each block the squared norm of the weighted \(a\) sum costs at most \(M(1+2P)\sum v_i^2\) by \(2v_iv_j\le v_i^2+v_j^2\) and degree \(\le2P\). The same holds for \(b\). Taking the difference costs a factor four. Only neighboring blocks can add positively, costing a factor three. Pair the total with \(g\), square and divide unless all weights vanish.

The source takes \(p_i=G_{D_i}-G_{Y_i}\) with a common pole at the mark for nested domains \(Y_i\subset D_i\). Subtract the Green function of a smaller disc from both terms to obtain finite energies. Exit charges require mutual contact for a positive pairing. A truncated ambient Green function supplies \(g\). Repeated contacts at the same lag then have bounded cost.

## Limits

The within-block sign hypothesis concerns the two separate families. One cannot count positive contacts of a different decomposed form. The application in the paper requires geometric thickness and a second displaced endpoint test.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, untested. Apply in the reflection-positive space to differences of nested slab probes with a shared ultraviolet part removed. First test the sign of long-lag pairings. Ordinary translates of one observable have nonnegative autocorrelation for positive transfer, so strict positivity defeats the naive choice.
- Density of hyperbolicity (2026-12-27) · ARGUED. Repeated inverse-branch contacts are the source application. The subsequent exclusion of near-identity returns was not certified here.
