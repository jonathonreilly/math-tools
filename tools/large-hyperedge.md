---
name: Start a cumulant expansion at its first large hyperedge
does: Show higher normalized cumulants vanish even with harmonic pair correlations.
use_when: Moments factor over subsets with different scales for pairs and larger sets.
kind: concentration
field: Probability
status: proved
checked: CHECKED by Codex by counting free labels for the initial and later edges
source: https://hexagonmath.org/2612.09580v1 pp. 15 and 22–23, Lemma 8.1 and (12.4)
found: 2026-12-28
---

## Statement

**PROVED** (fixed-order argument). Fix \(r\ge3\), \(N\to\infty\), \(N\le S^{2-\delta}\) for fixed \(0<\delta<2\). For every assignment \(j_i\in[1,N]\) and every subset \(I\subseteq[r]\), assume
\[
 E\prod_{i\in I}X_{j_i}=\prod_{i\in I}c_i
 \prod_{J\subseteq I,\ |J|\ge2}(1+H_J).
\]
Use the same factors under restriction, depending only on the labels in the factor. Assume uniformly \(|c_i|\le C_r\), \(|H_{ik}|\le C_r/(1+|j_i-j_k|)\), and \(|H_J|\le C_r S^{-|J|}\) for larger \(J\). Then the order \(r\) cumulant of \(N^{-1/2}\sum_j X_j\) tends to zero. Conjugate slots work with the same hypotheses.

## Why it works

**CHECKED.** Group the expansion by connected components on positions, even for repeated indices. The cumulant keeps just connected choices. Pair-only choices cost \(O_r(N^{1-r/2}\log^{r-1}(2N))\) by tree summation. Otherwise start with an \(m\)-edge, \(m\ge3\). Grow by intersecting edges which add vertices. Bound unused factors by constants. Sum backwards. A later pair costs \(O_r(\log(2N)/\sqrt N)\), an \(\ell\)-edge adding \(k<\ell\) vertices costs \(O_r(N^{k/2}S^{-\ell})\). The first costs \(O_r((\sqrt N/S)^m)\), which vanishes.

## Limits

No uniformity in \(r\), variance bound or generating-function radius follows. The independent-prime estimates providing the factors were not independently checked.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Untested. Try connected insertions in a normalized sum over time slabs. Reject an absolute expansion if already a three-slab factor lacks the scale gain at coincident labels. A fixed-order result alone cannot control log partition functions.
