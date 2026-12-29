---
name: Recovering positive product bounds from two-copy differences
does: Turn signed estimates on all subsets into decay of weighted joint errors even when the weights depend on one copy.
use_when: A replica comparison provides strong cancellation but an application requires nonnegative errors with arbitrary endpoint weights.
kind: bound
field: Probability and statistical mechanics
status: proved
checked: CHECKED by Codex for the independent-copy expansion, odd-size loss and closing induction.
source: https://doi.org/10.5281/zenodo.25645084 §4.2, p. 8, (4.4), with (4.2)–(4.3) on pp. 6–7.
found: 2026-12-28
---

## Statement

**PROVED** in an array of patches. Here are sufficient abstract hypotheses. On one probability space take \(0\le d_i\le K\), \(E d_i\le Ku\), \(0<u\le1,\ K\ge1\). Let primes denote a single independent copy of the whole space. Weights \(W\ge0\) depend only on the first copy, include 1, and satisfy \(E W\le1\). For every nonempty subset \(I\) of the finite index set, \(j=|I|\), assume \(K^{-1}\le Z_I\le K\) on the joint space and
\[
 |E[W Z_I\prod_{i\in I}(d_i-d'_i)]|\le K(Ku)^j
\]
for all allowed \(W\). With constants \(B,B'\) depending only on \(K\),
\[
 V_I=E\prod_{i\in I}d_i\le B^j(j!)^2 u^{\lfloor j/2\rfloor+1},
 \qquad
 A_I=\sup_W E[W\prod_{i\in I}d_i]\le (B')^j(j!)^2 u^{j/2}.
\]

## Why it works

**CHECKED.** Keep the shared factor \(Z_I\) until every term has a known sign. For even \(j\) and unit weight the two unmixed products add. Bound \(Z_I\) below there and above on all mixed terms, then factor across copies. For odd \(j\ge3\) discard one factor at cost \(K\). For arbitrary \(W\) isolate the all-first-copy term alone. With \(C=K^2\) and empty quantities 1 this gives
\[
 V_I\le C(Ku)^j+C\sum_{\emptyset\ne J\subsetneq I} V_J V_{I\setminus J}\quad(j\text{ even}),
\qquad
 A_I\le C(Ku)^j+C\sum_{\emptyset\ne J\subseteq I} V_J A_{I\setminus J}.
\]
The two smaller exponents for even \(j\) sum to at least \(j/2+1\). Removing one from an odd size preserves the target exponent. After factorial normalization the proper-subset factor is at most \(C\sum_{s=1}^{j-1}\binom js^{-1}=O(C/j)\), by separating the two ends and bounding the rest by \(1/\binom j2\) each. Cover finitely many small sizes by increasing \(B\), then take \(B'>2B\) sufficiently large to absorb also \(C(B/B')^j\) from the full subset.

## Limits

The uniform two-sided bound on \(Z_I\) matters at each depth. Individual \(d_i\) need not be independent within a copy. A singleton mean alone cannot control joint errors. For \(u=e^{-c\ell}\) one needs \(\ell\) at least a sufficiently large multiple of \(1+\log j\) to absorb factorial growth. The source's multi-source estimates are separate inputs.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, untested. If normalized patch errors for a seam are nonnegative, try this after a signed comparison. Kill the proposal if the product of normalization factors costs \(e^{cj}\) or the signed estimate needs an existing uniform row gap. No such uniform Wilson comparison was found.
